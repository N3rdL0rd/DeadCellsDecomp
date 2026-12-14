// This file has been completely decompiled.
package en.inter;

import level.LevelAudio;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class Flower extends en.Interactive {
    public static var __eclids: Array<Int> = [57154, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Flower);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 19.200000000000003;
        this.baseWeight = 0.0;
        super.initLife(3.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(26, 99999.0, 0.0, null);
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(21, 99999.0, 0.0, null);
        this.bumpResistance = 1.0;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var var65: LibGroup;
        var pivot2: SpritePivot;
        var lib4: SpriteLib;
        var groupName3: String;
        var var94: LibGroup;
        var lib3: SpriteLib;
        var groupName4: String;
        var var98: LibGroup;
        var var101: FrameData;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "rose", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var24: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            if (groupName2 == null) {
                var65 = lib2.currentGroup;
            } else {
                var65 = lib2.groups.get(groupName2);
            }
            var var70: Int = (var24 == null ? Std.random : var24)(var65.frames.length);
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName2 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName2 != null && groupName2 != spr2.groupName) {
                spr2.groupName = groupName2;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib4 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var94 = lib4.currentGroup;
                } else {
                    var94 = lib4.groups.get(groupName3);
                }
                spr2.group = var94;
                lib3 = spr2.lib;
                groupName4 = spr2.groupName;
                if (groupName4 == null) {
                    var98 = lib3.currentGroup;
                } else {
                    var98 = lib3.groups.get(groupName4);
                }
                if (var98 == null) {
                    var101 = null;
                } else {
                    var101 = var98.frames[var70];
                }
                spr2.frameData = var101;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($var70)';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(var70);
            } else {
                spr2.setEmptyTexture();
            }
        }
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            if (by != null) {
                return !Std.is(by, en.Bullet);
            }
            return true;
        }
        return false;
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        if (super.canReceiveAttack(a)) {
            return a.hasTag(18);
        }
        return false;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var43: Float;
        var var53: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onDamage(a);
        super.colorBlink(16708028, cast 1, 0.25);
        var life2: Int = this.life;
        var var30: String = switch (life2) {
            case 1: GetText.inlineL113(Lang.t, "Mais !?", null);
            case 2: GetText.inlineL113(Lang.t, "Aie !", null);
            default: GetText.inlineL113(Lang.t, "Aie !!", null);
        }
        if (this.life > 0 && !this.destroyed) {
            super.say(var30, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var43 = 0.0;
                } else {
                    var43 = get2.frames;
                }
                var53 = Math.ffloor(var43 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var53 >= get3.frames || !false) {
                    if (var53 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var53;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var53);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onDie(): Void {
        var var59: Null<Int>;
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("CourtyardKey", null), true, false);
        e.init();
        e.dx = (0.2 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
        e.dy = -0.6;
        var fx2: Fx = this._level.fx;
        var var43: Float = this.cx + this.xr;
        var var55: Float = (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0);
        if (this.lastAtkData != null) {
            var59 = this.lastAtkData.dirSourceToTarget();
        } else {
            var59 = 0;
        }
        fx2.jarExplosion(var43 * 24.0, var55, 15704666, 8859423, var59);
        var lAudio2: LevelAudio = this._level.lAudio;
        var random2: Int = Std.random(4);
        var var24: hxd.res.Sound = switch (random2) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var24, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        super.onDie();
    }

    public override function fixedUpdate(): Void {
        this.dx = 0.0;
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Flower.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Flower.__clid;
    }
}
