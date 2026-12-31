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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var flag2: Bool;
            if (super.get_pf() != null) {
                var pf2: Platform;
                pf2 = super.get_pf();
                var n2: Int;
                n2 = pf2.left + pf2.wid - 1 - this.cx;
                var pf: Platform;
                pf = super.get_pf();
                flag2 = n2 > this.cx - pf.left;
            } else {
                flag2 = true;
            }
            var lDir: Int = (flag2 ? 1 : -1);
            var flag3: Null<Bool> = true;
            if (flag3 == null) {
                flag3 = false;
            }
            (new en.inter.DarknessRemover(lvl, this.cx + 3 * lDir, this.cy, cast 5, flag3)).init();
        }
    }

    public override function initGfx(): Void {
        var dest: Rows.LevelRow2;
        var transitionTo: Rows.LevelRow2;
        var destLevelData: Rows.LevelRow2;
        var game: pr.Game;
        var data: tool.GameData;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var tile: h2d.Tile;
        super.initGfx();
        if (this.destLevel == null) {
            dest = null;
        } else {
            var get3: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            if ((cast get3 : Data.Level).transitionTo != null) {
                transitionTo = (cast ((cast get3 : Data.Level).transitionTo));
            } else {
                transitionTo = get3;
            }
            dest = transitionTo;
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
                        game = this._level.game;
                        data = game.data;
                        if (game.data.isLevelIncentivized(next.level)) {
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
        var aboveIcon: h2d.Bitmap = this.aboveIcon;
        var headX: Float = super.get_headX();
        var headY: Float = super.get_headY();
        aboveIcon.x = headX;
        aboveIcon.y = headY;
        this._level.scroller.addChildAt(this.aboveIcon, Const.DP_ROOM_FRONT);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.twitchIcon != null) {
            var twitchIcon: HSprite = this.twitchIcon;
            if (twitchIcon != null && twitchIcon.parent != null) {
                twitchIcon.parent.removeChild(twitchIcon);
            }
            this.twitchIcon = null;
        }
        if (this.aboveIcon != null) {
            var aboveIcon: h2d.Bitmap = this.aboveIcon;
            if (aboveIcon != null && aboveIcon.parent != null) {
                aboveIcon.parent.removeChild(aboveIcon);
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
        var info: { var gates: Int; var level: String; };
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
        var level2: Rows.LevelRow2;
        if (this.destLevel == null) {
            level2 = null;
        } else {
            var get2: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var transitionTo: Rows.LevelRow2 = ((cast get2 : Data.Level).transitionTo != null ? (cast ((cast get2 : Data.Level).transitionTo)) : get2);
            level2 = transitionTo;
        }
        if (level2.id == "ModedLevel" && this.destName != null) {
            return Lang.t.untranslated(this.destName);
        }
        var n: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(n, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        var flag2: Bool;
        if (flag) {
            var rooms: Array<Room> = ([] : Array<Room>);
            for (room in this._level.map.rooms) {
                if (room.rType == "Exit") {
                    rooms.push(room);
                }
            }
            flag2 = rooms.length <= 1;
        } else {
            flag2 = false;
        }
        if (flag2) {
            return GetText.inlineL113(Lang.t, "Next level", null);
        }
        var langT: GetText = Lang.t;
        var level3: Rows.LevelRow2;
        if (this.destLevel == null) {
            level3 = null;
        } else {
            var get3: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var transitionTo2: Rows.LevelRow2 = ((cast get3 : Data.Level).transitionTo != null ? (cast ((cast get3 : Data.Level).transitionTo)) : get3);
            level3 = transitionTo2;
        }
        return langT.get(level3.name, null);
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
        var flag: Bool;
        if (super.canBeActivated(by) && this.destLevel != null) {
            if (by._level != null) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var n: Int;
                    n = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, n)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = by._level.map;
                            }
                            cx = by.cx;
                            cy = by.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo")) {
            flag2 = this._level.game.isBossRush() && this._level.map.id != "BossRushHUB" && this._level.game.bossRush.hasBossRemaining(null);
        } else {
            return false;
        }
        return !flag2;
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
            var rand: libs.Rand = null;
            var flag: Bool = false;
            var count: Float;
            if (propsCount == null) {
                count = 0.0;
            } else {
                var typeof: Type.ValueType;
                typeof = Type.typeof(propsCount);
                switch (typeof) {
                    case TInt, TFloat:
                    count = cast(propsCount, Float);
                    case TBool:
                    count = (cast(propsCount, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                    var propsCount2: Array<Float>;
                    propsCount2 = cast cast propsCount;
                    if (propsCount2.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            count = propsCount2[0];
                        } else {
                            var propsCount3: Float = propsCount2[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                value = 0.9 + rand.rand() * 0.20000000000000007;
                            }
                            var value2: Float;
                            value2 = propsCount3 * value;
                            var value3: Float = (Type.typeof(propsCount2[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            count = value3;
                        }
                    } else {
                        if (flag) {
                            count = (propsCount2[0] + propsCount2[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var propsCount4: Float;
                                propsCount4 = propsCount2[0];
                                var propsCount5: Float = propsCount2[1];
                                count = propsCount4 + Math.random() * (propsCount5 - propsCount4);
                            } else {
                                var propsCount6: Float;
                                propsCount6 = propsCount2[0];
                                count = propsCount6 + rand.rand() * (propsCount2[1] - propsCount6);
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
        var flag2: Bool;
        if (dlcId != null) {
            var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlcId);
            tool.DLC.installMaskCacheDirty = true;
            if (tool.DLC.installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                tool.DLC.installMaskCacheDirty = false;
            }
            var flag3: Bool;
            switch (enumFromCdbId) {
                case RiseOfTheGiant:
                flag3 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                flag3 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                flag3 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                flag3 = tool.DLC.installMask & 8 != 0;
                case Purple:
                flag3 = tool.DLC.installMask & 16 != 0;
            }
            var flag4: Bool;
            if (flag3) {
                flag4 = true;
            } else {
                var get2: String;
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(enumFromCdbId) });
                var get3: String;
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var me: pr.Game;
                me = pr.Game.ME;
                if (me != null && tool.DLC.canShowStore()) {
                    me.modalPause();
                    new Confirmation(null, get2, () -> {
                        me.resume();
                        tool.DLC.showStore(enumFromCdbId);
                        return;
                    }, () -> me.resume(), get3, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(get2, null);
                }
                flag4 = false;
            }
            flag2 = !flag4;
        } else {
            flag2 = false;
        }
        if (flag2) {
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
                        var value4: Float;
                        value4 = 0.1 / lastMainLevelInfo.nextLevels.length;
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
                                var user: User = (this._level == null ? null : this._level.game.user);
                                var userStatsIncentivizedBiomesStats: haxe.Constraints.IMap<String, Float>;
                                userStatsIncentivizedBiomesStats = cast user.userStats.incentivizedBiomesStats;
                                var lLevel: String;
                                lLevel = l.level;
                                var user2: User = (this._level == null ? null : this._level.game.user);
                                var cur: Float = (cast user2.userStats.incentivizedBiomesStats : haxe.Constraints.IMap<String, Float>).get(l.level);
                                var value5: Float = cur + (l.level == this.destLevel ? value4 : -value4);
                                var clamped: Float = libs.MLib.fclamp(value5, 0.0, 1.0);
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
                var scaleX: Float;
                scaleX = s + 0.8;
                twitchIcon3.scaleX = scaleX;
                twitchIcon3.scaleY = scaleX;
            }
            var twitchIcon4: HSprite = this.twitchIcon;
            twitchIcon4.scaleX += ((s - this.twitchIcon.scaleX) * 0.3);
            var twitchIcon5: HSprite = this.twitchIcon;
            twitchIcon5.scaleY += ((s - this.twitchIcon.scaleY) * 0.3);
        }
        if (this.aboveIcon != null) {
            var aboveIcon: h2d.Bitmap = this.aboveIcon;
            var y: Float = super.get_headY() + 3.0 * Math.cos(pr.Game.ME.ftime * 0.05);
            aboveIcon.y = y;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._level.game.data._twitchMode && this.destLevel != null) {
            if (this.twitchIcon == null && tool.vote.NextLevel.isRunning()) {
                var n: Null<Int>;
                n = 0;
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY: Null<Float>;
                centerFactorY = 0.5;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                var hSprite: HSprite;
                hSprite = new HSprite(Assets.gameElements, "ok", n);
                if (null != null) {
                    null.addChild(hSprite);
                }
                var pivot: SpritePivot;
                pivot = hSprite.pivot;
                pivot.centerFactorX = cast(centerFactorX, Float);
                pivot.centerFactorY = cast(centerFactorY, Float);
                pivot.usingFactor = true;
                pivot.isUndefined = false;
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
        var flag: Bool;
        if (!this.locked && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo") && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null))) {
            flag = false;
        } else {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 10.0;
        }
        if (flag && !this.cd._hasSetF(901775360, 99999.0 * this.cd.baseFps, false)) {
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
