// This file has been completely decompiled.
package tool.weap;

import level.ItemGen;
import level.Platform;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;

class AlucardShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var game: pr.Game = pr.Game.ME;
        if (game != null && game.curLevel != null && game.user != null && this.item.hasAffix("FullSet")) {
            var gameData: tool.GameData = game.data;
            var gameFlag: Null<Int> = (gameData.gameFlags.exists("AlucardFullSet") ? gameData.gameFlags.get("AlucardFullSet") : 0);
            if (gameFlag == 0) {
                var itemGen: ItemGen;
                itemGen = new ItemGen(game.curLevel.map.seed, game.isScoring());
                var newItem: tool.InventItem;
                newItem = tool.InventItem.fromItem("TPSword", this.item.getRawItemLevel());
                itemGen.generateStats(newItem, game.user, this.item.getUpgradeLevel(), true, (null : Array<String>));
                itemGen.finalizeLegendary(newItem);
                var value: Null<Float>;
                value = 0.3;
                var value2: Null<Float>;
                value2 = cast 2;
                if (value2 == null) {
                    value2 = 0.1;
                }
                if (value == null) {
                    value = 0.35;
                }
                this.owner._level.fx.customMask(15843890, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner2: en.Hero;
                owner2 = this.owner;
                this.owner._level.fx.dust((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 15843890);
                (new en.inter.ItemDrop(game.curLevel, this.owner.cx, this.owner.cy, newItem, false, false)).init();
                game.data.gameFlags.set("AlucardFullSet", 1);
            }
        }
        if (HUD.ME != null) {
            var tpSword: tool.Cooldown.Weapon = this.owner.weaponsManager.findItemKindInMain("TPSword");
            if (this.owner.inventory.getBackpackWeapon() != this.item && tpSword != null) {
                var tile: h2d.Tile;
                tile = Assets.ui.getTile("skillSlotAlucard");
                HUD.ME.setCustomWeaponsFg(tile);
            } else {
                HUD.ME.setCustomWeaponsFg(null);
            }
        }
    }

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
        var chargeS: Float = chainInf.charge;
        var partialPct: Float = this.item.getShieldAbsorb();
        var animDurationMultiplier: Null<Float> = chainInf.props.duration;
        var totalParryDurationS: Null<Float> = chainInf.props.duration2;
        var playedAnim: Bool = false;
        s.dynOnChargeStart = () -> {
        playedAnim = false;
        if (this.get_cycle() != 2 && this.get_cycle() != 5) {
            this.parryForS(cast(totalParryDurationS, Float));
        }
        return;
    };
        s.dynOnCharging = function(r:Float): Void {
            var playedAnim2: Bool = playedAnim;
            if (!playedAnim2) {
                var hasAlucardSword: Bool = this.owner.weaponsManager.hasInMain(tool.weap.TPSword);
                var animId: String = (this.get_cycle() < 3 && hasAlucardSword ? chainInf.props.altAnim : chainInf.animId);
                var play: AnimManager = this.owner.spr.get_anim().play(animId, null, null);
                var sprLib: SpriteLib = this.owner.spr.lib;
                var currentGroup: LibGroup = (animId == null ? sprLib.currentGroup : sprLib.groups.get(animId));
                if (!play.destroyed && play.stack.length > 0) {
                    var stack: AnimInstance;
                    stack = play.stack[play.stack.length - 1];
                    stack.speed = currentGroup.anim.length / (cast(animDurationMultiplier, Float) * 30.0);
                }
                playedAnim = true;
            }
        };
        s.dynOnAttackAnim = function(): Void {
        };
        s.dynOnInterrupt = function(r: Float) {
        if (pr.Game.ME == null) {
            return;
        }
        this.owner.removeAllAffects(96);
    };
    }

    public function parryForS(durationS: Float): Void {
        this.parriedSomething = false;
        this.owner.setAffectS(96, durationS, this.owner.getRelevantTierFor(this.item), null);
        this.owner.lastParryShield = this;
        this.owner._level.fx.shieldParryStart(this.owner, 4480637, null);
        super.onShieldStartParry();
    }

    public override function dynOnFxFrame(cinf2: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        var hasAlucardSword: Bool = this.owner.weaponsManager.hasInMain(tool.weap.TPSword);
        var fxId: String = (super.get_cycle() < 3 && hasAlucardSword ? cinf.props.hitFx : cinf.fxId);
        if (fxId != null) {
            var absAnimSpd: Float;
            if (cinf.animSpd == null) {
                absAnimSpd = 1.0;
            } else {
                var animSpd: Float = cast(cinf.animSpd, Float);
                absAnimSpd = (animSpd < 0.0 ? -animSpd : animSpd);
            }
            this.lastFx = this.owner._level.fx.playWeaponFx(this.owner, fxId, absAnimSpd * super.get_curSkill().getCastSpeed(), (cinf.fxProps != null ? cinf.fxProps.fxOffset : null), null, null);
        }
        if (super.get_cycle() == 2 || super.get_cycle() == 5) {
            this.parryForS(cast(cinf.props.duration2, Float));
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null, (null : Null<Float>), null);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float;
                ownerCellX = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        switch (super.get_cycle()) {
            case 1:
                this.owner._level.viewport.shakeS(0.4, 0.25, 0.2);
                this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
                var owner3: en.Hero = this.owner;
                var value6: Float = 0.2 * this.owner.dir;
                if (owner3.life > 0 && !owner3.destroyed) {
                    var n2: Int;
                    n2 = (value6 > 0.0 ? 1 : -1);
                    var value7: Float;
                    value7 = 0.5 + (owner3.dx + owner3.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
                    var absDiff: Float;
                    if (owner3.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var ownerCellX: Float;
                        ownerCellX = owner3.cx + owner3.xr;
                        var left2: Int;
                        if (n2 == -1) {
                            left2 = owner3.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = owner3.get_pf();
                            left2 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = ownerCellX - left2;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value7 < absDiff) {
                        (cast owner3 : Entity).bump(value6, 0.0, true);
                    }
                }
            case 2:
                this.owner._level.viewport.shakeS(0.3, 0.6, 0.3);
            case 4:
                var owner4: en.Hero = this.owner;
                var value11: Float = 0.2 * this.owner.dir;
                if (owner4.life > 0 && !owner4.destroyed) {
                    var n3: Int;
                    n3 = (value11 > 0.0 ? 1 : -1);
                    var value12: Float;
                    value12 = 0.5 + (owner4.dx + owner4.bdx + (value11 < 0.0 ? -value11 : value11)) * 5.0;
                    var absDiff: Float;
                    if (owner4.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var ownerCellX: Float;
                        ownerCellX = owner4.cx + owner4.xr;
                        var left3: Int;
                        if (n3 == -1) {
                            left3 = owner4.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = owner4.get_pf();
                            left3 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = ownerCellX - left3;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value12 < absDiff) {
                        (cast owner4 : Entity).bump(value11, 0.0, true);
                    }
                }
                this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
                this.owner._level.viewport.shakeS(0.6, 0.4, 0.25);
            case 5:
                this.owner._level.viewport.shakeS(0.4, 0.9, 0.4);
        }
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner5._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2, super.get_cycle());
                anyHit = true;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var value16: Float = (this.item.hasTag("LongerComboWindow") ? 1.5 : cast 1);
        cd2.setF("specialAtk", value16 * cd3.baseFps, false);
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.has("alucardShieldCrit") || _cycle >= 3);
        atk.addTag(30);
        tool.atk.AttackUtils.hit(atk, e);
        if (this.isLastCycle()) {
            e.bump(this.owner.dir * 0.1, -0.15, null);
        }
    }

    public override function isLastCycle(): Bool {
        return super.isLastCycle() || super.get_cycle() == 2;
    }

    public override function onShieldEndParry(): Void {
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        var ownerCd: tool.Cooldown = this.owner.cd;
        var frames: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var toolCdInst: tool.Cooldown.ToolCdInst = ownerCd.fastCheck.get(ownerCd.key("alucardShieldCrit"));
        if (toolCdInst != null && frames < toolCdInst.frames && false) {} else {
            if (frames <= 0.0 && toolCdInst != null) {
                if (toolCdInst != null) {
                    ownerCd.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    ownerCd.fastCheck.remove(toolCdInst.k);
                }
            } else {
                if (toolCdInst != null) {
                    toolCdInst.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(1346371584, frames);
                    ownerCd.fastCheck.set(ownerCd.key("alucardShieldCrit"), cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function counterGrenade(source: en.Grenade): Void {
        var repelled: Array<Entity> = cast source.counter(this.item, this.owner.getRelevantTierFor(this.item));
        for (e in repelled) {
            e.addAllAffixesFrom(this.item);
        }
        this.onShieldBlock(null, true);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.inventory.getBackpackWeapon() == this.item || super.hasCycleLossCD() || super.get_cycle() > 0) {
            return;
        }
        var tpSword: tool.Cooldown.Weapon = this.owner.weaponsManager.findInMain(tool.weap.TPSword);
        if (tpSword != null && tpSword.cd.has("specialAtk")) {
            super.set_cycle(3);
            super.setCycleLossCD();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.owner.inventory.getBackpackWeapon() == this.item) {
            return;
        }
        if ((super.get_cycle() == 0 || super.get_cycle() == 3) && this.parriedSomething && super.get_curSkill().chargeF > 0.0 && this.owner.weaponsManager.hasButtonPressedForWeapon(this)) {
            var curSkill2: tool.Weapon.WeaponSkill = super.get_curSkill();
            if (curSkill2.chargeF > 0.0) {
                var value: Float;
                value = curSkill2.chargeF - curSkill2.secToFrames(-0.2);
                curSkill2.chargeF = (value > 1.0 ? value : 1.0);
            }
            var curSkill3: tool.Weapon.WeaponSkill = super.get_curSkill();
            this.parryForS(curSkill3.chargeF > 0.0 ? curSkill3.framesToSec(curSkill3.chargeF) : 0.0);
            var hasAlucardSword: Bool = this.owner.weaponsManager.hasInMain(tool.weap.TPSword);
            var animId: String = (super.get_cycle() < 3 && hasAlucardSword ? super.get_curSkillInf().props.altAnim : super.get_curSkillInf().animId);
            var play: AnimManager = this.owner.spr.get_anim().play(animId, null, null);
            var sprLib: SpriteLib = this.owner.spr.lib;
            var currentGroup: LibGroup = (animId == null ? sprLib.currentGroup : sprLib.groups.get(animId));
            var animLength: Int = currentGroup.anim.length;
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            if (!play.destroyed && play.stack.length > 0) {
                var stack: AnimInstance;
                stack = play.stack[play.stack.length - 1];
                stack.speed = animLength / ((curSkill.chargeF > 0.0 ? curSkill.chargeF : 0.0) * 0.5);
            }
        }
    }
}
