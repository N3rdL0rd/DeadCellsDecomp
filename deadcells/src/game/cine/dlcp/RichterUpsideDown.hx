// This file has been completely decompiled.
package cine.dlcp;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_7330 {
    Ctx(arg0: en.inter.npc.RichterNpc, arg1: RichterUpsideDown);
}

class RichterUpsideDown extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.RichterNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> {
        var var25: Int;
        var hero2: en.Hero = this.hero;
        var var17: RichterUpsideDown = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx + 3 * -npc.dir) * 24;
        if (npc == null) {
            var25 = hero2.dir;
        } else {
            var var27: Float = hero2.cx + hero2.xr;
            var25 = ((npc.cx + npc.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var25, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(__anon_17906, 0, "");
        this.cm.__add(() -> this.hero.lookAt(npc), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(npc, null), 0, null);
        this.cm.__add(__anon_17909, 100, null);
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_1", null), null, null, null), 0, null);
        this.cm.__add(__anon_17911, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_2", null), null, null, null), 0, null);
        this.cm.__add(__anon_17913, 0, "");
        this.cm.__add(() -> npc.say(Lang.t.get("DLCP_RICHTER_UPSIDE_DOWN_CINE_3", null), null, null, null), 0, null);
        this.cm.__add(__anon_17915, 0, "");
        this.cm.__add(() -> {
        var var25: Int;
        var hero2: en.Hero = this.hero;
        var var17: RichterUpsideDown = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx + 2 * -npc.dir) * 24;
        if (npc == null) {
            var25 = hero2.dir;
        } else {
            var var27: Float = hero2.cx + hero2.xr;
            var25 = ((npc.cx + npc.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var25, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(__anon_17917, 0, "");
        this.cm.__add(() -> this.hero.spr.get_anim().play("kickChest", null, null), 0, null);
        this.cm.__add(__anon_17919, 600, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.footKick(this.hero), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6), 0, null);
        this.cm.__add(function() {
        var pivot2: SpritePivot;
        var var15: LibGroup;
        var var49: LibGroup;
        var var20: FrameData;
        var npcCage: HSprite = npc.cage;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (npcCage.allocated && npcCage.lib != null) {
                npcCage.lib.removeChild(npcCage);
            }
            npcCage.lib = null;
            if (npcCage.allocated) {
                npcCage.lib.addChild(npcCage);
            }
            if (npcCage.pivot.isUndefined) {
                pivot2 = npcCage.pivot;
                pivot2.centerFactorX = npcCage.lib.defaultCenterX;
                pivot2.centerFactorY = npcCage.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (npcCage.groupName != "upsideDownCage") {
            npcCage.groupName = "upsideDownCage";
        }
        if (!npcCage.destroyed && npcCage.lib != null && npcCage.groupName != null) {
            var lib3: SpriteLib = npcCage.lib;
            var groupName2: String = npcCage.groupName;
            if (groupName2 == null) {
                var15 = lib3.currentGroup;
            } else {
                var15 = lib3.groups.get(groupName2);
            }
            npcCage.group = var15;
            var lib2: SpriteLib = npcCage.lib;
            var groupName3: String = npcCage.groupName;
            if (groupName3 == null) {
                var49 = lib2.currentGroup;
            } else {
                var49 = lib2.groups.get(groupName3);
            }
            if (var49 == null) {
                var20 = null;
            } else {
                var20 = var49.frames[1];
            }
            npcCage.frameData = var20;
            if (npcCage.frameData == null) {
                throw 'Unknown frame: ${npcCage.groupName}(${1})';
            }
            if (npcCage.rawTile == null) {
                npcCage.rawTile = npcCage.lib.pages[npcCage.frameData.page].clone();
            } else {
                npcCage.rawTile.setTexture(npcCage.lib.pages[npcCage.frameData.page].innerTex);
            }
            if (npcCage.lastPage != npcCage.frameData.page && npcCage.onPageChange != null) {
                npcCage.onPageChange();
            }
            npcCage.lastPage = npcCage.frameData.page;
            npcCage.setFrame(1);
        } else {
            npcCage.setEmptyTexture();
        }
    }, 0, null);
        this.cm.__add(__anon_17924, 500, null);
        this.cm.__add((__anon_17925).bind(__ClosureCtx_7330.Ctx(npc, this)), 0, null);
        this.cm.__add(__anon_17927, 200, null);
        this.cm.__add(() -> npc.setDepth(Const.DP_ROOM_MAIN), 0, null);
        this.cm.__add(__anon_17929, 0, "jumped");
        this.cm.__add(__anon_17930, 500, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> npc.onEndCine(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hero != null && pr.Game.ME.curLevel.viewport != null) {
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
        }
    }

    public static function __anon_17906(): Void {
    }

    public static function __anon_17909(): Void {
    }

    public static function __anon_17911(): Void {
    }

    public static function __anon_17913(): Void {
    }

    public static function __anon_17915(): Void {
    }

    public static function __anon_17917(): Void {
    }

    public static function __anon_17919(): Void {
    }

    public static function __anon_17924(): Void {
    }

    public static function __anon_17925(npc: __ClosureCtx_7330): Void {
        var play2: AnimManager = (switch (npc) { case __ClosureCtx_7330.Ctx(__param, _): __param; }).spr.get_anim().play("npcRichterJump", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.3;
        }
        play2.onEnd(() -> (switch (npc) { case __ClosureCtx_7330.Ctx(_, __param): __param; }).cm.signal("jumped"));
    }

    public static function __anon_17927(): Void {
    }

    public static function __anon_17929(): Void {
    }

    public static function __anon_17930(): Void {
    }
}
