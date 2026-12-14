// This file has been completely decompiled.
package en.inter.door;

import achievements.EAchievement;
import level.GameplayMod;
import level.LevelMap;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class TimedDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.TimedDoor);
    public static var __eclids: Array<Int> = [8743, 30924, 47977, 38538];

    public var limitS: Float;
    public var frozenTime: Null<Float>;
    public var dLight: HSprite;
    public var dGlow: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, absoluteTimeS: Float) {
        var var11: LevelMap;
        var var42: Bool;
        var var78: Float;
        var var85: Float;
        super(lvl, x, y);
        this.limitS = absoluteTimeS;
        this.hei = 96.0;
        this.radius = 24.0;
        this.locked = true;
        super.set_breakable(false);
        this.autoClose = false;
        super.set_closed(true);
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.map;
        }
        var var14: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var11.infos.flagsProps;
        if (null != null) {
            var42 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var42 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var14 != null) {
                    var42 = infosFlagsProps.gameplayFlags & 1 << cast(var14, Int) != 0;
                } else {
                    if (null != null) {
                        var42 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var42 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var42 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var11.infos.group != 3 && var11.infos.group != 1) {
            var var76: pr.Level = this._level;
            var cx2: Int = this.cx;
            if (super.get_pf() == null) {
                var78 = 0.0;
            } else {
                var85 = this.cx + this.xr - super.get_pf().left;
                var78 = (var85 < 0.0 ? -var85 : var85);
            }
            var var27: Null<Bool> = true;
            if (var27 == null) {
                var27 = false;
            }
            (new en.inter.DarknessRemover(var76, cx2 + (var78 >= 4.0 ? -3 : 3), this.cy, null, var27)).init();
        }
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin((this.broken ? "timeDoorBroken" : "timeDoor"), "timeDoorSide", "hingeTimeDoor", null, 7, null);
        this.openSideId = "timeDoorSideOpen";
        var var40: Null<Int> = 0;
        var var11: Null<Float> = 0.5;
        var var12: Null<Float> = cast 1;
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var11 == null) {
            var11 = 0.0;
        }
        if (var40 == null) {
            var40 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "timeDoorLightOn", var40, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var11, Float);
        pivot2.centerFactorY = cast(var12, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.dLight = hSprite;
        this._level.scroller.addChildAt(this.dLight, Const.DP_ROOM_MAIN);
        var var51: Null<Int> = 0;
        var var53: Null<Float> = 0.5;
        var var28: Null<Float> = 0.5;
        if (var28 == null) {
            var28 = 0.0;
        }
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var51 == null) {
            var51 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "timeDoorLightOnGlow", var51, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var53, Float);
        pivot3.centerFactorY = cast(var28, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.dGlow = hSprite2;
        this._level.scroller.addChildAt(this.dGlow, Const.DP_ROOM_MAIN);
        this.dGlow.blendMode = h2d.BlendMode.Add;
        this.updateDoorLights();
        super.setPermanentLightTip(Lang.t.untranslated(""), null, Direction.Up);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.dLight != null) {
            this.dLight.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.dGlow != null) {
            this.dGlow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16744448, "minimapTimedDoor", null, null, null, null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var15: Bool;
        var var46: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var62: Bool;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var84: Float;
        var var96: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        var var38: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((var38 < 0.0 ? 0.0 : var38) <= 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var var43: Float = 0.4 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1115684864)) {
                var15 = true;
            } else {
                var46 = Math.ffloor(var43 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1115684864);
                if (get2 == null || var46 >= get2.frames || !false) {
                    if (var46 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var46;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1115684864, var46);
                            cd2.fastCheck.set(1115684864, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var15 = false;
            }
            var62 = !var15;
        } else {
            var62 = false;
        }
        if (var62 && !this.cd.fastCheck.exists(1117782016)) {
            var var75: String = GetText.inlineL113(Lang.t, "Cette porte a été condamnée il y a ::time::. Dommage...", { _time: Lang.ftime(this._level.game.data.gameTimeS - this.limitS, true, null) });
            if (by.life > 0 && !by.destroyed) {
                by.say(var75, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get3 = by.cd.fastCheck.get(226492416);
                    if (get3 == null) {
                        var84 = 0.0;
                    } else {
                        var84 = get3.frames;
                    }
                    var96 = Math.ffloor(var84 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                    get4 = byCd.fastCheck.get(226492416);
                    if (get4 == null || var96 >= get4.frames || !false) {
                        if (var96 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                byCd.cdList.remove(get4);
                                get4.frames = 0.0;
                                byCd.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var96;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(226492416, var96);
                                byCd.fastCheck.set(226492416, cdInst2);
                                byCd.cdList.push(cdInst2);
                            }
                        }
                    }
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var5: Int;
        super.onCooldownEnd(k, idx);
        if (k == "autoOpen") {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var5 = this.dir;
            } else {
                var5 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            super.openFast(-var5, null);
            super.applyPermanentlyOpen();
        }
        if (k == "announce") {
            this._level.game.log.text(GetText.inlineL113(Lang.t, "Porte minutée déverrouillée !", null), null, null, null);
            Achievements.setAchievement(EAchievement.EXPLO_FIRST_TIMEDDOOR);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var dLight2: HSprite = this.dLight;
        dLight2.posChanged = true;
        dLight2.x = this.side.x;
        dLight2.posChanged = true;
        dLight2.y = this.side.y;
        var var21: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((var21 < 0.0 ? 0.0 : var21) > 0.0) {
            var dGlow2: HSprite = this.dGlow;
            dGlow2.posChanged = true;
            dGlow2.x = this.side.x;
            dGlow2.posChanged = true;
            dGlow2.y = this.side.y - 67.19999999999999;
        } else {
            var dGlow3: HSprite = this.dGlow;
            dGlow3.posChanged = true;
            dGlow3.x = this.side.x;
            dGlow3.posChanged = true;
            dGlow3.y = this.side.y - 24.0;
        }
        var var47: Float = 0.03 * Math.cos(pr.Game.ME.ftime * 0.15);
        this.dGlow.alpha = 0.09 + var47;
        var var54: Float = 1.0 - this.openFactor * 2.0;
        var dGlow4: HSprite = this.dGlow;
        dGlow4.alpha *= (var54 < 0.0 ? 0.0 : (var54 > 1.0 ? 1.0 : var54));
        var var64: Float = 1.0 - this.openFactor * 2.0;
        this.dLight.alpha = (var64 < 0.0 ? 0.0 : (var64 > 1.0 ? 1.0 : var64));
        var dGlow5: HSprite = this.dGlow;
        var dLight3: HSprite = this.dLight;
        dLight3.posChanged = true;
        dGlow5.posChanged = true;
        dGlow5.scaleX = dLight3.scaleX = this.side.scaleX;
    }

    public function updateDoorLights(): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var21: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var59: LibGroup;
        var var26: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var128: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var133: LibGroup;
        var var136: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var213: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var218: LibGroup;
        var var221: FrameData;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName8: String;
        var var298: LibGroup;
        var lib9: SpriteLib;
        var groupName9: String;
        var var303: LibGroup;
        var var306: FrameData;
        var var35: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((var35 < 0.0 ? 0.0 : var35) > 0.0) {
            var dLight2: HSprite = this.dLight;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (dLight2.allocated && dLight2.lib != null) {
                    dLight2.lib.removeChild(dLight2);
                }
                dLight2.lib = null;
                if (dLight2.allocated) {
                    dLight2.lib.addChild(dLight2);
                }
                if (dLight2.pivot.isUndefined) {
                    pivot2 = dLight2.pivot;
                    pivot2.centerFactorX = dLight2.lib.defaultCenterX;
                    pivot2.centerFactorY = dLight2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (dLight2.groupName != "timeDoorLightOn") {
                dLight2.groupName = "timeDoorLightOn";
            }
            if (!dLight2.destroyed && dLight2.lib != null && dLight2.groupName != null) {
                lib3 = dLight2.lib;
                groupName2 = dLight2.groupName;
                if (groupName2 == null) {
                    var21 = lib3.currentGroup;
                } else {
                    var21 = lib3.groups.get(groupName2);
                }
                dLight2.group = var21;
                lib2 = dLight2.lib;
                groupName3 = dLight2.groupName;
                if (groupName3 == null) {
                    var59 = lib2.currentGroup;
                } else {
                    var59 = lib2.groups.get(groupName3);
                }
                if (var59 == null) {
                    var26 = null;
                } else {
                    var26 = var59.frames[0];
                }
                dLight2.frameData = var26;
                if (dLight2.frameData == null) {
                    throw 'Unknown frame: ${dLight2.groupName}(${0})';
                }
                if (dLight2.rawTile == null) {
                    dLight2.rawTile = dLight2.lib.pages[dLight2.frameData.page].clone();
                } else {
                    dLight2.rawTile.setTexture(dLight2.lib.pages[dLight2.frameData.page].innerTex);
                }
                if (dLight2.lastPage != dLight2.frameData.page && dLight2.onPageChange != null) {
                    dLight2.onPageChange();
                }
                dLight2.lastPage = dLight2.frameData.page;
                dLight2.setFrame(0);
            } else {
                dLight2.setEmptyTexture();
            }
            var dGlow2: HSprite = this.dGlow;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (dGlow2.allocated && dGlow2.lib != null) {
                    dGlow2.lib.removeChild(dGlow2);
                }
                dGlow2.lib = null;
                if (dGlow2.allocated) {
                    dGlow2.lib.addChild(dGlow2);
                }
                if (dGlow2.pivot.isUndefined) {
                    pivot3 = dGlow2.pivot;
                    pivot3.centerFactorX = dGlow2.lib.defaultCenterX;
                    pivot3.centerFactorY = dGlow2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (dGlow2.groupName != "timeDoorLightOnGlow") {
                dGlow2.groupName = "timeDoorLightOnGlow";
            }
            if (!dGlow2.destroyed && dGlow2.lib != null && dGlow2.groupName != null) {
                lib4 = dGlow2.lib;
                groupName4 = dGlow2.groupName;
                if (groupName4 == null) {
                    var128 = lib4.currentGroup;
                } else {
                    var128 = lib4.groups.get(groupName4);
                }
                dGlow2.group = var128;
                lib5 = dGlow2.lib;
                groupName5 = dGlow2.groupName;
                if (groupName5 == null) {
                    var133 = lib5.currentGroup;
                } else {
                    var133 = lib5.groups.get(groupName5);
                }
                if (var133 == null) {
                    var136 = null;
                } else {
                    var136 = var133.frames[0];
                }
                dGlow2.frameData = var136;
                if (dGlow2.frameData == null) {
                    throw 'Unknown frame: ${dGlow2.groupName}(${0})';
                }
                if (dGlow2.rawTile == null) {
                    dGlow2.rawTile = dGlow2.lib.pages[dGlow2.frameData.page].clone();
                } else {
                    dGlow2.rawTile.setTexture(dGlow2.lib.pages[dGlow2.frameData.page].innerTex);
                }
                if (dGlow2.lastPage != dGlow2.frameData.page && dGlow2.onPageChange != null) {
                    dGlow2.onPageChange();
                }
                dGlow2.lastPage = dGlow2.frameData.page;
                dGlow2.setFrame(0);
            } else {
                dGlow2.setEmptyTexture();
            }
        } else {
            var dLight3: HSprite = this.dLight;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (dLight3.allocated && dLight3.lib != null) {
                    dLight3.lib.removeChild(dLight3);
                }
                dLight3.lib = null;
                if (dLight3.allocated) {
                    dLight3.lib.addChild(dLight3);
                }
                if (dLight3.pivot.isUndefined) {
                    pivot4 = dLight3.pivot;
                    pivot4.centerFactorX = dLight3.lib.defaultCenterX;
                    pivot4.centerFactorY = dLight3.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                }
            }
            if (dLight3.groupName != "timeDoorLightOff") {
                dLight3.groupName = "timeDoorLightOff";
            }
            if (!dLight3.destroyed && dLight3.lib != null && dLight3.groupName != null) {
                lib6 = dLight3.lib;
                groupName6 = dLight3.groupName;
                if (groupName6 == null) {
                    var213 = lib6.currentGroup;
                } else {
                    var213 = lib6.groups.get(groupName6);
                }
                dLight3.group = var213;
                lib7 = dLight3.lib;
                groupName7 = dLight3.groupName;
                if (groupName7 == null) {
                    var218 = lib7.currentGroup;
                } else {
                    var218 = lib7.groups.get(groupName7);
                }
                if (var218 == null) {
                    var221 = null;
                } else {
                    var221 = var218.frames[0];
                }
                dLight3.frameData = var221;
                if (dLight3.frameData == null) {
                    throw 'Unknown frame: ${dLight3.groupName}(${0})';
                }
                if (dLight3.rawTile == null) {
                    dLight3.rawTile = dLight3.lib.pages[dLight3.frameData.page].clone();
                } else {
                    dLight3.rawTile.setTexture(dLight3.lib.pages[dLight3.frameData.page].innerTex);
                }
                if (dLight3.lastPage != dLight3.frameData.page && dLight3.onPageChange != null) {
                    dLight3.onPageChange();
                }
                dLight3.lastPage = dLight3.frameData.page;
                dLight3.setFrame(0);
            } else {
                dLight3.setEmptyTexture();
            }
            var dGlow3: HSprite = this.dGlow;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (dGlow3.allocated && dGlow3.lib != null) {
                    dGlow3.lib.removeChild(dGlow3);
                }
                dGlow3.lib = null;
                if (dGlow3.allocated) {
                    dGlow3.lib.addChild(dGlow3);
                }
                if (dGlow3.pivot.isUndefined) {
                    pivot5 = dGlow3.pivot;
                    pivot5.centerFactorX = dGlow3.lib.defaultCenterX;
                    pivot5.centerFactorY = dGlow3.lib.defaultCenterY;
                    pivot5.usingFactor = true;
                    pivot5.isUndefined = false;
                }
            }
            if (dGlow3.groupName != "timeDoorLightOffGlow") {
                dGlow3.groupName = "timeDoorLightOffGlow";
            }
            if (!dGlow3.destroyed && dGlow3.lib != null && dGlow3.groupName != null) {
                lib8 = dGlow3.lib;
                groupName8 = dGlow3.groupName;
                if (groupName8 == null) {
                    var298 = lib8.currentGroup;
                } else {
                    var298 = lib8.groups.get(groupName8);
                }
                dGlow3.group = var298;
                lib9 = dGlow3.lib;
                groupName9 = dGlow3.groupName;
                if (groupName9 == null) {
                    var303 = lib9.currentGroup;
                } else {
                    var303 = lib9.groups.get(groupName9);
                }
                if (var303 == null) {
                    var306 = null;
                } else {
                    var306 = var303.frames[0];
                }
                dGlow3.frameData = var306;
                if (dGlow3.frameData == null) {
                    throw 'Unknown frame: ${dGlow3.groupName}(${0})';
                }
                if (dGlow3.rawTile == null) {
                    dGlow3.rawTile = dGlow3.lib.pages[dGlow3.frameData.page].clone();
                } else {
                    dGlow3.rawTile.setTexture(dGlow3.lib.pages[dGlow3.frameData.page].innerTex);
                }
                if (dGlow3.lastPage != dGlow3.frameData.page && dGlow3.onPageChange != null) {
                    dGlow3.onPageChange();
                }
                dGlow3.lastPage = dGlow3.frameData.page;
                dGlow3.setFrame(0);
            } else {
                dGlow3.setEmptyTexture();
            }
        }
    }

    public override function fixedUpdate(): Void {
        var cd2: tool.Cooldown;
        var var80: Float;
        var var21: Bool;
        var var84: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var tw2: Tweenie;
        var var30: (Void -> Dynamic);
        var var31: (Void -> Float);
        var var32: ((Dynamic) -> Void);
        var var33: ((Float) -> Void);
        var _tween: Tween;
        var cd3: tool.Cooldown;
        var var109: Float;
        var var39: Bool;
        var var116: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var164: Bool;
        var var173: Float;
        var var175: Float;
        var var184: Float;
        var var197: Float;
        var cd4: tool.Cooldown;
        var var257: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var285: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var314: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        super.fixedUpdate();
        this.permanentLT.offY = -40.0 * this._level.scroller.scaleY;
        var var66: Float = this.limitS - this._level.game.data.gameTimeS;
        var remain: Float = (var66 < 0.0 ? 0.0 : var66) + 1.0;
        if (this.frozenTime != null) {
            this.pText.set_text(Lang.ftime(cast(this.frozenTime, Float), null, null));
            this.pText.set_textColor(9226015);
        } else {
            if (this._level.game.data.gameTimeS >= this.limitS) {
                cd2 = this.cd;
                var80 = 99999.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(796917760)) {
                    var21 = true;
                } else {
                    var84 = Math.ffloor(var80 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(796917760);
                    if (get2 == null || var84 >= get2.frames || !false) {
                        if (var84 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var84;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(796917760, var84);
                                cd2.fastCheck.set(796917760, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var21 = false;
                }
                if (!var21) {
                    tw2 = this.tw;
                    var30 = () -> this.fxOpenFactor;
                    if (var30 == null) {
                        var31 = null;
                    } else {
                        var31 = () -> cast(var30(), Float);
                    }
                    var32 = (_setV) -> this.fxOpenFactor = cast(_setV, Float);
                    var33 = var32;
                    _tween = tw2.create_(var31, var33, 0.1, 0.0, TType.TLinear, cast 200);
                    this._level.fx.timedDoorCondemned(this);
                    this.updateDoorLights();
                }
                cd3 = this.cd;
                var109 = 0.03 * this.cd.baseFps;
                if (cd3.fastCheck.exists(1119879168)) {
                    var39 = true;
                } else {
                    var116 = Math.ffloor(var109 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(1119879168);
                    if (get3 == null || var116 >= get3.frames || !false) {
                        if (var116 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var116;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1119879168, var116);
                                cd3.fastCheck.set(1119879168, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var39 = false;
                }
                if (!var39) {
                    this._level.fx.timedDoorCondemnedState(this);
                }
                this.pText.set_text(Lang.t.untranslated(""));
            } else {
                this.pText.set_text(Lang.ftime(remain, null, null));
                this.pText.set_textColor((remain > 10.0 ? 16777215 : 16711680));
            }
        }
        if (!this.cd.fastCheck.exists(1117782016)) {
            var var160: Float = this.limitS - this._level.game.data.gameTimeS;
            var164 = (var160 < 0.0 ? 0.0 : var160) > 0.0;
        } else {
            var164 = false;
        }
        if (var164) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e == null) {
                    var173 = 99999.0;
                } else {
                    if (e == null) {
                        var175 = 99999.0;
                    } else {
                        var184 = this.cx + this.xr - (e.cx + e.xr);
                        var197 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var175 = var184 * var184 + var197 * var197;
                    }
                    var173 = Math.sqrt(var175);
                }
                if (var173 <= 3.0 && (e.sightCheckCase(this.cx - 1, this.cy, false, null) || e.sightCheckCase(this.cx + 1, this.cy, false, null))) {
                    this._level.fx.timedDoorReached(this);
                    this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_speed.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    this.frozenTime = this.limitS - this._level.game.data.gameTimeS + 1.0;
                    cd4 = this.cd;
                    var257 = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(1121976320);
                    if (get4 == null || var257 >= get4.frames || !false) {
                        if (var257 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var257;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(1121976320, var257);
                                cd4.fastCheck.set(1121976320, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    cd5 = this.cd;
                    var285 = Math.ffloor(1.2 * this.cd.baseFps * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(914358272);
                    if (get5 == null || var285 >= get5.frames || !false) {
                        if (var285 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var285;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(914358272, var285);
                                cd5.fastCheck.set(914358272, cdInst4);
                                cd5.cdList.push(cdInst4);
                            }
                        }
                    }
                    cd6 = this.cd;
                    var314 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                    get6 = cd6.fastCheck.get(1117782016);
                    if (get6 == null || var314 >= get6.frames || !false) {
                        if (var314 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                cd6.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd6.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var314;
                            } else {
                                cdInst5 = new tool.Cooldown.CdInst(1117782016, var314);
                                cd6.fastCheck.set(1117782016, cdInst5);
                                cd6.cdList.push(cdInst5);
                            }
                        }
                    }
                    if (this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
                        new tool.vote.Praise(GetText.inlineL113(Lang.t, "Porte minutée ouverte !", null));
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.TimedDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var bytesAlignBuffer2: hl.Bytes;
        super.serialize(__ctx);
        var limitS2: Float = this.limitS;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), limitS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, limitS2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        if (this.frozenTime == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 1;
            var frozenTime2: Float = cast(this.frozenTime, Float);
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            if ((@:privateAccess out5.pos) & 3 == 0) {
                (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), frozenTime2);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, frozenTime2);
                ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("limitS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frozenTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.TimedDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.limitS = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var13: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        if (input2.get(inPos2) == 0) {
            this.frozenTime = null;
        } else {
            var float2: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.frozenTime = float2;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.TimedDoor.__eclids;
    }
}
