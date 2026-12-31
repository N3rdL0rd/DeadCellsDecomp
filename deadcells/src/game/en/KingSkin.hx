// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.RandDeck;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import shader.ColorMap;

class KingSkin extends Entity {
    @:generated public static var __eclids: Array<Int> = [60313, 38538];

    @:s public var runSpd: Float = 0.23;
    @:s public var runFrames: Int = 0;
    public var runAnims: Array<String>;
    public var hasWineGlass: Bool = true;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 54.0;
    }

    public override function init(): Void {
        this.runAnims = ["run", "runB", "runDance", "runInjured", "runBInjured"].copy();
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var skin: Rows.SkinRow = null;
        var rtIterator382Rows = (cast (cast (Data.skin.all)) : Array<Rows.SkinRow>);
        var rtIterator382Index: Int = 0;
        while (rtIterator382Index < rtIterator382Rows.length) {
            var s = rtIterator382Rows[rtIterator382Index++];
            if (s.item == "KingDefault") {
                skin = s;
                break;
            }
        }
        var defaultAnimGroup: String = "idle";
        var spriteLib: SpriteLib = Assets.getHeroLib(skin);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(defaultAnimGroup);
        super.initSprite(spriteLib, defaultAnimGroup, 0.5, 0.5, Const.DP_ROOM_MAIN_HERO, true, null, normalTexture);
        this.spr.get_anim().registerStateAnim("rollEnd", 14, 0.6, function(): Bool {
        var arg0Dx2: LevelMap;
        var list: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap2: LevelMap;
        var n2: Int;
        var n3: Int;
        var flag2: Bool;
        var levelMap4: LevelMap;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            if (this.affects[3].length > 0) {
                flag2 = this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("rollEnd") : LibGroup).anim.length / 60.0 * 0.5;
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            levelMap4 = (this._level == null ? null : this._level.map);
            var arg0Cx2: Int = this.cx;
            var arg0Cy: Int = this.cy;
            return !(arg0Cx2 >= 0 && arg0Cx2 < levelMap4.wid && arg0Cy >= 0 && arg0Cy < levelMap4.hei && levelMap4.collisions[arg0Cx2 + arg0Cy * levelMap4.wid] & 64 != 0);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("rolling", 12, null, () -> this.affects[3].length > 0);
        this.spr.get_anim().registerStateAnim("jumpDown", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap5: LevelMap;
        var arg0Cx: Int;
        var n4: Int;
        var arg0Yr: Float;
        var levelMap6: LevelMap;
        var groundYr: Float;
        var flag3: Bool;
        var levelMap7: LevelMap;
        var levelMap2: Int;
        var n5: Int;
        var flag4: Bool;
        if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            var rtStaged = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag4 = !rtStaged;
        } else {
            flag4 = false;
        }
        if (flag4 && this.dy >= 0.0) {
            return !this.cd.fastCheck.exists(734003200);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("jumpUp", 10, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap8: LevelMap;
        var arg0Cx: Int;
        var n6: Int;
        var arg0Yr: Float;
        var levelMap6: LevelMap;
        var groundYr: Float;
        var flag3: Bool;
        var levelMap9: LevelMap;
        var n7: Int;
        var levelMap2: Int;
        if (!this.cd.fastCheck.exists(1562378240) && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            return !flag3;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 7, null, () -> this.cd.fastCheck.exists(65011712));
        this.spr.get_anim().registerStateAnim("stun", 6, null, function(): Bool {
        var arg0Dx2: LevelMap;
        var levelMap10: LevelMap;
        var arg0Cx: Int;
        var n8: Int;
        var arg0Yr: Float;
        var levelMap: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap11: LevelMap;
        var n9: Int;
        var n10: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            if (this.affects[8].length > 0) {
                return this.getHighestAffectDurationS(8) > 0.15;
            }
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("crouch", 5, null, function(): Bool {
        if (this.affects[3].length <= 0) {
            var affect = this.affects[0];
            return affect.length > 0;
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("walk", 4, null, function(): Bool {
        var arg0Dx2: LevelMap;
        var n8: LevelMap;
        var arg0Cx: Int;
        var levelMap5: Int;
        var arg0Yr: Float;
        var levelMap: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var n9: LevelMap;
        var n11: Int;
        var levelMap9: Int;
        var flag5: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        flag5 = (flag || !(!this.cd.fastCheck.exists(1562378240))) && { var arg0Dx: Float = this.dx; (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= this.runSpd * 0.1; };
        if (flag5) {
            return this.cd.fastCheck.exists(222298112);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 2, null, function(): Bool {
        var levelMap3: LevelMap;
        var n8: LevelMap;
        var arg0Cx: Int;
        var levelMap5: Int;
        var arg0Yr: Float;
        var levelMap6: LevelMap;
        var flag6: Bool;
        var n11: LevelMap;
        var levelMap7: Int;
        var n7: Int;
        var flag4: Bool;
        var arg0Dx: Float = this.dx;
        var arg0Dx2: Float = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx);
        var value: Float = this.runSpd * 0.25;
        if (arg0Dx2 >= value) {
            var rtStaged = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag4 = rtStaged || this.cd.fastCheck.exists(1562378240);
        } else {
            flag4 = false;
        }
        if (flag4) {
            return this._level.game.hasCinematic();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("wallRun", 3, 1.5, function(): Bool {
        var levelMap: Float;
        if (this.collisionMode == CollisionMode.WallGrab) {
            var value2: Float = this.dy + this.bdy;
            levelMap = (value2 < 0.0 ? -value2 : value2);
            return levelMap >= 0.1;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("wallIdle", 2, null, () -> this.collisionMode == CollisionMode.WallGrab);
        this.spr.get_anim().registerStateAnim("wineIdle", 1, null, () -> this.hasWineGlass);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> !this.hasWineGlass);
        this.spr.get_anim().registerTransition("dash", "crouch", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("dash", "idle", "endDashCrouch", null, null, null);
        this.spr.get_anim().registerTransition("jumpUp", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("rollEnd", "idle", "rollIdle", 0.6, null, null);
        this.spr.get_anim().registerTransition("idle", "interact", "idleInteract", 2.5, null, null);
        this.spr.get_anim().registerTransition("interact", "idle", "interactIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("idle", "crouchInteract", "idleCrouchInteract", 2.5, null, null);
        this.spr.get_anim().registerTransition("crouchInteract", "idle", "crouchInteractIdle", cast 1, null, null);
        this.spr.get_anim().registerTransition("idle", "knocking", "idleKnocking", 1.5, null, null);
        this.spr.get_anim().registerTransition("knocking", "idle", "knockingIdle", 1.25, null, null);
        this.spr.get_anim().registerTransition("idle", "remain", "idleRemain", null, null, null);
        this.spr.get_anim().registerTransition("remain", "idle", "remainIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "stairs", "idleStairs", 1.5, null, null);
        this.spr.get_anim().registerTransition("idle", "castA", "idleCastA", 1.5, null, null);
        this.spr.get_anim().registerTransition("castA", "idle", "castAIdle", 1.5, null, null);
        for (id in this.runAnims) {
            {
                var anim2: AnimManager = this.spr.get_anim();
                var value3 = ["castA"];
                var list: Array<String> = ["idle", id];
                var value4: Null<Float> = 1.5;
                if (value4 == null) {
                    value4 = 1.0;
                }
                for (item in value3) {
                    for (item2 in list) {
                        anim2.registerTransition(item, item2, "castAIdle", value4, false, null);
                    }
                }
            }
            {
                var anim3: AnimManager = this.spr.get_anim();
                var value5 = ["land"];
                var list2: Array<String> = ["idle", id];
                var value6: Null<Float> = 1.5;
                if (value6 == null) {
                    value6 = 1.0;
                }
                for (item3 in value5) {
                    for (item4 in list2) {
                        anim3.registerTransition(item3, item4, "rise", value6, false, null);
                    }
                }
            }
            {
                var anim4: AnimManager = this.spr.get_anim();
                var value7 = ["crouch"];
                var list3: Array<String> = ["idle", id];
                var value8: Null<Float> = 1.5;
                if (value8 == null) {
                    value8 = 1.0;
                }
                for (item5 in value7) {
                    for (item6 in list3) {
                        anim4.registerTransition(item5, item6, "rise", value8, false, null);
                    }
                }
            }
            {
                var anim5: AnimManager = this.spr.get_anim();
                var value9 = ["endClimb"];
                var list4: Array<String> = ["idle", id];
                var value10: Null<Float> = 1.25;
                if (value10 == null) {
                    value10 = 1.0;
                }
                for (item7 in value9) {
                    for (item8 in list4) {
                        anim5.registerTransition(item7, item8, "rise", value10, false, null);
                    }
                }
            }
            this.spr.get_anim().registerTransition("dash", id, "endDashRun", null, null, null);
            this.spr.get_anim().registerTransition(id, "jumpDown", "jumpTransition", null, null, null);
            this.spr.get_anim().registerTransition(id, "idle", "runIdle", 1.25, null, () -> this.runFrames >= 15.0);
            this.spr.get_anim().registerTransition("idle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("runIdle", id, "idleRun", null, null, null);
            this.spr.get_anim().registerTransition("rollEnd", id, "rollRun", 0.75, null, null);
            {
                var anim6: AnimManager = this.spr.get_anim();
                var value11 = ["blockDashShield"];
                var list5: Array<String> = ["idle", id];
                var value12: Null<Float> = cast 2;
                if (value12 == null) {
                    value12 = 1.0;
                }
                for (item9 in value11) {
                    for (item10 in list5) {
                        anim6.registerTransition(item9, item10, "blockEndDashShield", value12, false, null);
                    }
                }
            }
        }
        this.spr.get_anim().registerTransition("atkPunchA", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("atkPunchB", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("atkPunchC", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("comboKickA", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("comboKickB", "*", "fightIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("comboKickC", "*", "fightIdle", cast 2, null, null);
        super.set_easeSpritePos(true);
        this.initColorMap(skin);
    }

    public function initColorMap(inf: Rows.SkinRow): Void {
        var s: ColorMap = (cast this.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            this.spr.removeShader(s);
        }
        var map: h3d.mat.Texture = Assets.getHeroColorMap(inf);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_king8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function isPlayingRunAnim(): Bool {
        for (id in this.runAnims) {
            var anim: AnimManager;
            anim = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == id) {
                    return true;
                }
            }
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isPlayingRunAnim()) {
            this.runFrames++;
        } else {
            this.runFrames = 0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.KingSkin.__eclids;
    }
}
