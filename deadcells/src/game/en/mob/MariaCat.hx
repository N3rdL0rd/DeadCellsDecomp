// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

class MariaCat extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.MariaCat {
        var e: en.mob.MariaCat = new en.mob.MariaCat(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [64573, 32068, 38538];

    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var lastJumpPos: tool.CPoint;
    public var maria: en.inter.npc.Maria;
    public var maxJumpDistance: Float;
    public var positionDecisionHelper: tool.DecisionHelper<Dynamic>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "MariaCat", dmgTier, lifeTier);
        this.isAlwaysUpdated = true;
        this.hei = 24.0;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        this.setAffectS(64, 99999.0);
        this.setAffectS(25, 99999.0);
        this.setAffectS(84, 99999.0);
        this.setAffectS(18, 99999.0);
        this.hasEntityTouchChecks = false;
        this.ignoreDetection = true;
        this.colLayer = 0;
        this.activationPriority = 20.0;
        this.needsLongPress = true;
    }

    public override function init(): Void {
        super.init();
        this.lastJumpPos = new tool.CPoint(0, 0);
        for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19054) : Array<en.inter.npc.Maria>)) {
            this.maria = m;
        }
        this.positionDecisionHelper = new tool.DecisionHelper((cast new hl.types.ArrayObj() : Array<Dynamic>));
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Cat.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Cat0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jumpFly", 20, null, function(): Bool {
        var frames: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
        } else {
            return false;
        }
        return frames / this.cd.baseFps >= 0.1;
    });
        this.spr.get_anim().registerStateAnim("run", 1, 1.1, () -> this.isWalking() && this.getMoveSpeedMul() > 1.0);
        this.spr.get_anim().registerStateAnim("trot", 1, 1.1, () -> this.isWalking());
        this.spr.get_anim().registerStateAnim("IdleGround", 0, null, null);
        this.spr.get_anim().registerTransition("trot", "run", "TrottoRun", null, null, null);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (x == 133 || x == 8 || x == 15 || x == 23) {
            var f: Float = super.getDiminishingFactor(71, 2, 3, (cast 5) * 3.0);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setAffectS(x, sec * cast(this._infos.props.prct, Float) * f, val, ignoreResist);
        } else {
            super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function onFocus(): Void {
        if (this.canBeActivated(this._level.game.hero)) {
            var lt: LightTip = super.createLightTip(null);
            lt.addControlLabel([6], GetText.inlineL113(Lang.t, "DLCP_MARIA_CAT_INTERACT", null), true);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (by.inventory.countItemKind("MariaCatKey") <= 0) {
            return !this.cd.fastCheck.exists(1606418432);
        }
        return false;
    }

    public override function onBeginLongPress(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1608515584, 3.0 * this.cd.baseFps, false);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.lockAiS(2.0);
        var key: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("MariaCatKey", null), true, false);
        key.init();
        key.dx = 0.15;
        key.dy = -0.3;
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
        var inlineL113: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_CAT_MEOW", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(inlineL113, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        this.cd._setS(1606418432, 99999.0, false);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = () -> ([] : Array<Entity>);
        this.teleJump.interruptOnNoTarget = false;
        this.teleJump.chooseDestination = this.getFleePosition;
        this.teleJump.dynOnChargeStart = function(): Void { this.teleJump.defaultOnChargeStart(); };
        this.teleJump.onJumpEndCallback = function() {
        this.spr.get_anim().stopWithStateAnims();
        var arg0Spr: HSprite = this.spr;
        arg0Spr.rotation = 0.0;
    };
        this.maxJumpDistance = cast(this.teleJump.infos.props.distance, Float);
    }

    public function getFleePosition(): { var x: Int; var y: Int; } {
        var self = this;
        var maxJumpDistance: Float = this.maxJumpDistance;
        var fleeCandidatePositions: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
        for (item in Bresenham.getDisc(this.cx, this.cy, Std.int(maxJumpDistance))) {
            var levelMap: LevelMap = (self._level == null ? null : self._level.map);
            var spotK: Int = cast 5;
            var n: Int;
            n = item.x + item.y * levelMap.wid;
            var flag: Bool;
            if (n >= levelMap.fastSpots.length) {
                flag = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = levelMap.fastSpots[n];
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
            }
            var flag2: Bool;
            if (!flag) {
                var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                var x3: Int;
                x3 = item.x;
                var n2: Int;
                n2 = item.y - 1;
                flag2 = !(levelMap2.hasColl(x3, n2));
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                var x4: Int;
                x4 = item.x;
                var y3: Int;
                y3 = item.y;
                flag3 = !(levelMap3.hasColl(x4, y3));
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
                var x5: Int;
                x5 = item.x;
                var y4: Int;
                y4 = item.y;
                flag4 = !(x5 >= 0 && x5 < levelMap4.wid && y4 >= 0 && y4 < levelMap4.hei && levelMap4.collisions[x5 + y4 * levelMap4.wid] & 512 != 0);
            } else {
                flag4 = false;
            }
            var hasColl: Bool;
            if (flag4) {
                var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                var x6: Int;
                x6 = item.x;
                var n3: Int;
                n3 = item.y + 1;
                hasColl = levelMap5.hasColl(x6, n3);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                var levelMap6: LevelMap = (self._level == null ? null : self._level.map);
                if (levelMap6.getRoomAt(item.x, item.y) != null) {
                    fleeCandidatePositions.push(item);
                }
            }
        }
        this.positionDecisionHelper.resetWithItems((cast fleeCandidatePositions : Array<Dynamic>));
        if (this.lastJumpPos != null) {
            (cast this.positionDecisionHelper : tool.DecisionHelper<h2d.col.IPoint>).score(function(item2) {
                var x2: Float = item2.x;
                var y2: Float = item2.y;
                var lastJumpPosCx: Float = self.lastJumpPos.cx;
                var lastJumpPosCy: Float = self.lastJumpPos.cy;
                return Math.sqrt((x2 - lastJumpPosCx) * (x2 - lastJumpPosCx) + (y2 - lastJumpPosCy) * (y2 - lastJumpPosCy)) * 1.5;
            });
        }
        if (this.maria == null) {
            for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19054) : Array<en.inter.npc.Maria>)) {
                this.maria = m;
            }
        }
        if (this.maria != null) {
            (cast this.positionDecisionHelper : tool.DecisionHelper<h2d.col.IPoint>).score(function(item3) {
                var x7: Float = item3.x;
                var y5: Float = item3.y;
                var mariaCx: Float = self.maria.cx;
                var mariaCy: Float = self.maria.cy;
                var value: Float = Math.sqrt((x7 - mariaCx) * (x7 - mariaCx) + (y5 - mariaCy) * (y5 - mariaCy));
                return (value < 20.0 ? value * 3.0 : 0.0);
            });
        }
        (cast this.positionDecisionHelper : tool.DecisionHelper<h2d.col.IPoint>).score(function(item4) {
            var levelMap7: LevelMap = (self._level == null ? null : self._level.map);
            return (levelMap7.platformGrid[item4.x + (item4.y + 1) * levelMap7.wid] != self.get_pf() ? 35.0 : 0.0);
        });
        (cast this.positionDecisionHelper : tool.DecisionHelper<h2d.col.IPoint>).score(function(item5) {
            return ((self._level == null ? null : self._level.map).getRoomAt(item5.x, item5.y).rType == "Lore" ? -10000.0 : 0.0);
        });
        (cast this.positionDecisionHelper : tool.DecisionHelper<h2d.col.IPoint>).score(function(item6) return Math.random() * 40.0);
        var pos: h2d.col.IPoint = (cast this.positionDecisionHelper : tool.DecisionHelper<h2d.col.IPoint>).getBest();
        if (pos != null && this.lastJumpPos != null) {
            var lastJumpPos: tool.CPoint = this.lastJumpPos;
            lastJumpPos.cx = pos.x;
            lastJumpPos.cy = pos.y;
        }
        var best: h2d.col.IPoint = (cast this.positionDecisionHelper : tool.DecisionHelper<h2d.col.IPoint>).getBest();
        return cast best;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.cd.fastCheck.exists(1606418432) && !this.destroyed) {
            super.destroy();
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320) || this.teleJump.chargeF > 0.0 || this.cd.fastCheck.exists(1608515584)) {
            return;
        }
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (gameHero == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value < 2.0 && !this.cd.fastCheck.exists(1610612736)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1608515584, 2.0 * this.cd.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1610612736, 99999.0 * this.cd.baseFps, false);
            this.spr.get_anim().play("jumpLand", null, null);
            var gameHero2: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1));
            var value5: Float = -dir * 0.4;
            if (this.life > 0 && !this.destroyed) {
                var n: Int;
                n = (value5 > 0.0 ? 1 : -1);
                var value6: Float = 0.5 + (this.dx + this.bdx + (value5 < 0.0 ? -value5 : value5)) * 5.0;
                var value7: Float;
                if (super.get_pf() == null) {
                    value7 = 0.0;
                } else {
                    var value8: Float;
                    value8 = this.cx + this.xr;
                    var left: Int;
                    if (n == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value9: Float;
                    value9 = value8 - left;
                    value7 = (value9 < 0.0 ? -value9 : value9);
                }
                if (value6 < value7) {
                    super.bump(value5, -0.6, true);
                }
            }
            this._level.fx.attackAnnounce(this);
        }
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            this.teleJump.prepare(null);
            return;
        }
        super.behaviourAi();
    }

    public override function setAttackTarget(target: Entity): Void {
    }

    public override function setNemesisTarget(e: Entity): Void {
    }

    public override function onDie(): Void {
        super.onDie();
    }

    public override function behaviour_platformPatrol(): Void {
        if (!(super.get_pf() != null && !this.cd.fastCheck.exists(73400320) && !(0.0 < this.teleJump.chargeF)) || this.cd.fastCheck.exists(1608515584)) {
            return;
        }
        if (this.delayedVolte == null) {
            var move: tool.AutoMove = this.move;
            var n: Int;
            if (this.dir == -1) {
                n = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf: Platform;
                pf = super.get_pf();
                n = pf.left + pf.wid - 1 - this.pfEndMinDist;
            }
            move.goto(n, super.get_pf().walkY);
            var n2: Int;
            if (this.dir == -1) {
                n2 = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf2: Platform;
                pf2 = super.get_pf();
                n2 = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
            }
            var distToBorder: Float = Math.abs(n2 - this.cx);
            if (distToBorder <= 2.0) {
                this.forceTelejump();
            }
            var wid: Int = super.get_pf().wid;
            if (wid <= 3) {
                this.forceTelejump();
            }
        }
        if (super.isNearSpikes()) {
            this.forceTelejump();
        }
    }

    public function forceTelejump(): Void {
        this.teleJump.resetCoolDown();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
        if (!this.cd.fastCheck.exists(1608515584)) {
            return;
        }
        var gameHero: en.Hero = this._level.game.hero;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
    }

    public override function postUpdate(): Void {
        var prevX: Float = (this.cx + this.xr) * 24.0;
        var prevY: Float = (this.cy + this.yr) * 24.0;
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.cd.fastCheck.exists(73400320)) {
            var diffY: Float = (this.cy + this.yr) * 24.0 - prevY;
            var diffX: Float = (this.cx + this.xr) * 24.0 - prevX;
            var angle: Float = Math.atan2(diffY, diffX);
            var catAnimAngle: Float = (this.dir == 1 ? -0.9 : -2.3);
            if (Math.abs(angle + 1.57) > 0.1) {
                var spr: HSprite;
                spr = this.spr;
                spr.rotation = angle - catAnimAngle;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.MariaCat.__eclids;
    }
}
