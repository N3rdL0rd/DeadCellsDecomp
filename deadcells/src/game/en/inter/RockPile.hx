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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.RockPile);

    public var blocks: Array<{ var dx: Float; var dy: Float; var e: HSprite; var fixed: Bool; var onGround: Bool; var x: Float; var y: Float; }>;
    public var rockColor: Int;
    public var hole: tool.FPoint;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.rockColor = 3237767;
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 48.0;
        this.radius = this.hei * 0.5;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        var a: Float;
        var d: Float;
        var slib2: SpriteLib;
        var var35: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<FrameData>;
        var var25: Int;
        var var109: Null<Int>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var121: Float;
        var var126: Float;
        var var132: Float;
        var ePivot2: SpritePivot;
        var ePivot3: SpritePivot;
        var eLib2: SpriteLib;
        var eGroupName: String;
        var var172: LibGroup;
        var eLib: SpriteLib;
        var eGroupName2: String;
        var var176: LibGroup;
        var var50: FrameData;
        var var225: Float;
        var var239: Float;
        var blocks2: Array<{ var dx: Float; var dy: Float; var e: HSprite; var fixed: Bool; var onGround: Bool; var x: Float; var y: Float; }>;
        var var57: { var dx: Float; var dy: Float; var e: HSprite; var fixed: Bool; var onGround: Bool; var x: Float; var y: Float; };
        var eX: Float;
        var eY: Float;
        super.initGfx();
        this.hole = new tool.FPoint((this.cx + this.xr) * 24.0 - 16.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 9.0);
        super.initSprite(this._level.slib, "gravats", 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        this.blocks = ([] : Array<{ var dx: Float; var dy: Float; var e: HSprite; var fixed: Bool; var onGround: Bool; var x: Float; var y: Float; }>);
        var n: Int = 10;
        for (i in 0...n) {
            a = i / (n - 1) * 6.28 + Math.random() * 0.3 * (Std.random(2) * 2 - 1);
            d = 3.0 + Math.random() * 10.0;
            slib2 = this._level.slib;
            if (0 < 0 || !slib2.groups.exists("gravatsParticle") || (slib2.groups.get("gravatsParticle") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "gravatsParticle";
            }
            var35 = (null == null ? Std.random : null);
            groups2 = slib2.groups;
            get2 = slib2.groups.get("gravatsParticle");
            frames2 = cast get2.frames;
            var25 = get2.frames.length;
            var25 = var35(get2.frames.length);
            var109 = var25;
            if (var109 == null) {
                var109 = 0;
            }
            e = new HSprite(slib2, "gravatsParticle", var109, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK_FX);
            var121 = Math.random() * 0.3;
            var126 = Std.random(2) * 2 - 1;
            e.posChanged = true;
            e.rotation = var121 * var126;
            var132 = 0.9 + Math.random() * 0.20000000000000007;
            e.posChanged = true;
            e.scaleX = var132;
            e.posChanged = true;
            e.scaleY = var132;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.5;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            if (i == 0) {
                e.posChanged = true;
                e.x = this.hole.x;
                e.posChanged = true;
                e.y = this.hole.y;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (e.allocated && e.lib != null) {
                        e.lib.removeChild(e);
                    }
                    e.lib = null;
                    if (e.allocated) {
                        e.lib.addChild(e);
                    }
                    if (e.pivot.isUndefined) {
                        ePivot3 = e.pivot;
                        ePivot3.centerFactorX = e.lib.defaultCenterX;
                        ePivot3.centerFactorY = e.lib.defaultCenterY;
                        ePivot3.usingFactor = true;
                        ePivot3.isUndefined = false;
                    }
                }
                if (e.groupName != "gravatsRock") {
                    e.groupName = "gravatsRock";
                }
                if (!e.destroyed && e.lib != null && e.groupName != null) {
                    eLib2 = e.lib;
                    eGroupName = e.groupName;
                    if (eGroupName == null) {
                        var172 = eLib2.currentGroup;
                    } else {
                        var172 = eLib2.groups.get(eGroupName);
                    }
                    e.group = var172;
                    eLib = e.lib;
                    eGroupName2 = e.groupName;
                    if (eGroupName2 == null) {
                        var176 = eLib.currentGroup;
                    } else {
                        var176 = eLib.groups.get(eGroupName2);
                    }
                    if (var176 == null) {
                        var50 = null;
                    } else {
                        var50 = var176.frames[0];
                    }
                    e.frameData = var50;
                    if (e.frameData == null) {
                        throw 'Unknown frame: ${e.groupName}(${0})';
                    }
                    if (e.rawTile == null) {
                        e.rawTile = e.lib.pages[e.frameData.page].clone();
                    } else {
                        e.rawTile.setTexture(e.lib.pages[e.frameData.page].innerTex);
                    }
                    if (e.lastPage != e.frameData.page && e.onPageChange != null) {
                        e.onPageChange();
                    }
                    e.lastPage = e.frameData.page;
                    e.setFrame(0);
                } else {
                    e.setEmptyTexture();
                }
            } else {
                var225 = this.hole.x + Math.cos(a) * d + Math.random() * 8.0 * (Std.random(2) * 2 - 1);
                var239 = this.hole.y + Math.sin(a) * d + Math.random() * 8.0 * (Std.random(2) * 2 - 1);
                e.posChanged = true;
                e.x = var225;
                e.posChanged = true;
                e.y = var239;
            }
            blocks2 = cast this.blocks;
            var57 = cast {};
            var57.e = e;
            eX = e.x;
            var57.x = e.x;
            eY = e.y;
            var57.y = e.y;
            var57.fixed = true;
            var57.onGround = false;
            var57.dx = cast 0;
            var57.dy = cast 0;
            blocks2.push(var57);
        }
    }

    public override function dispose(): Void {
        var eE: HSprite;
        super.dispose();
        for (e in this.blocks) {
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.blocks = null;
    }

    public function shakeForS(t: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1163919360);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1163919360, var18);
                    cd2.fastCheck.set(1163919360, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function explode(): Void {
        for (e in this.blocks) {
            e.fixed = false;
            e.dx = -(5.0 + Math.random() * 10.0);
            e.dy = -(2.0 + Math.random() * 6.0);
        }
    }

    public override function postUpdate(): Void {
        var var2: User;
        var var7: Null<Int>;
        var var35: User;
        var var40: Bool;
        var eE: HSprite;
        var eE2: HSprite;
        var eE3: HSprite;
        var var70: Float;
        var eE4: HSprite;
        var var94: Float;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.game.user;
        }
        var story2: tool.StoryManager = var2.story;
        if (story2.counters.exists("kingKilled")) {
            var7 = story2.counters.get("kingKilled");
        } else {
            var7 = 0;
        }
        if (var7 == 1) {
            if (this._level == null) {
                var35 = null;
            } else {
                var35 = this._level.game.user;
            }
            var40 = !var35.itemMeta.hasUnlockedItem("KingDefault");
        } else {
            var40 = false;
        }
        this.visible = var40;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x -= 10.0;
        var i: Int = 0;
        for (e in this.blocks) {
            eE = e.e;
            eE.posChanged = true;
            eE.x = e.x;
            eE2 = e.e;
            eE2.posChanged = true;
            eE2.y = e.y;
            e.e.set_visible(this.visible);
            if (this.cd.fastCheck.exists(1163919360)) {
                eE3 = e.e;
                var70 = tool.Cooldown.inlineL243(eE3.x, Math.cos(pr.Game.ME.ftime * 1.5 + i * (2.0 + Math.random() * 0.5)), this.cd, 1163919360);
                eE3.posChanged = true;
                eE3.x = var70;
                eE4 = e.e;
                var94 = tool.Cooldown.inlineL243(eE4.y, Math.cos(4.0 + pr.Game.ME.ftime * 1.3 + i * (2.0 + Math.random() * 0.5)), this.cd, 1163919360);
                eE4.posChanged = true;
                eE4.y = var94;
            }
            i++;
        }
        if (this.cd.fastCheck.exists(1163919360)) {
            var spr3: HSprite = this.spr;
            var var112: Float = tool.Cooldown.inlineL243(spr3.x, Math.cos(pr.Game.ME.ftime * 1.5), this.cd, 1163919360);
            spr3.posChanged = true;
            spr3.x = var112;
        }
    }

    public override function fixedUpdate(): Void {
        var var10: LevelMap;
        var var4: Int;
        var var43: Int;
        var eE: HSprite;
        var rotation2: Float;
        var var74: Float;
        var var17: LevelMap;
        var var79: LevelMap;
        var cx2: Int;
        var var84: Int;
        var yr2: Float;
        var var25: LevelMap;
        var var27: Float;
        var var129: Bool;
        var var111: LevelMap;
        var var113: Int;
        var var114: Int;
        var var140: LevelMap;
        var var145: Int;
        var var151: Int;
        var var168: Bool;
        super.fixedUpdate();
        for (e in this.blocks) {
            if (e.fixed) {
                continue;
            }
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var4 = Std.int(e.x / 24.0);
            var43 = Std.int((e.y + 2.0) / 24.0);
            if (!(var4 < 0 || var4 >= var10.wid || var43 < 0 || var43 >= var10.hei || var10.collisions[var4 + var43 * var10.wid] & 1 != 0)) {
                e.onGround = false;
            }
            if (!e.onGround) {
                e.dy += 0.4;
            }
            e.x += e.dx;
            e.y += e.dy;
            e.dx *= 0.96;
            e.dy *= 0.96;
            eE = e.e;
            rotation2 = eE.rotation;
            var74 = e.dx * 0.03;
            if (this._level != null) {
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                if (var17 != null) {
                    if (this._level == null) {
                        var79 = null;
                    } else {
                        var79 = this._level.map;
                    }
                    cx2 = this.cx;
                    var84 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var79.wid || var84 < 0 || var84 >= var79.hei || var79.collisions[cx2 + var84 * var79.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var25 = null;
                        } else {
                            var25 = this._level.map;
                        }
                        var27 = this.xr;
                        var27 = var25.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var27 && this.dy == 0.0) {
                            var129 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var111 = null;
                                } else {
                                    var111 = this._level.map;
                                }
                                var113 = this.cx;
                                var114 = this.cy;
                                var129 = var113 >= 0 && var113 < var111.wid && var114 >= 0 && var114 < var111.hei && var111.collisions[var113 + var114 * var111.wid] & 512 != 0;
                            } else {
                                var129 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var111 = null;
                            } else {
                                var111 = this._level.map;
                            }
                            var113 = this.cx;
                            var114 = this.cy;
                            var129 = var113 >= 0 && var113 < var111.wid && var114 >= 0 && var114 < var111.hei && var111.collisions[var113 + var114 * var111.wid] & 512 != 0;
                        } else {
                            var129 = false;
                        }
                    }
                } else {
                    var129 = false;
                }
            } else {
                var129 = false;
            }
            eE.posChanged = true;
            eE.rotation = rotation2 + (var74 < 0.0 ? -var74 : var74) * (var129 ? 1.0 : 0.5);
            if (!e.onGround) {
                if (this._level == null) {
                    var140 = null;
                } else {
                    var140 = this._level.map;
                }
                var145 = Std.int(e.x / 24.0);
                var151 = Std.int((e.y + 2.0) / 24.0);
                var168 = var145 < 0 || var145 >= var140.wid || var151 < 0 || var151 >= var140.hei || var140.collisions[var145 + var151 * var140.wid] & 1 != 0;
            } else {
                var168 = false;
            }
            if (var168) {
                e.dy = 0.0;
                e.onGround = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RockPile.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.RockPile.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.rockColor = 3237767;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
