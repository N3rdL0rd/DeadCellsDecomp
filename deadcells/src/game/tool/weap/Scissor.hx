// This file has been completely decompiled.
package tool.weap;

import libs.Delayer;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Scissor extends tool.Cooldown.Weapon {
    public var delayer: Delayer;
    public var mobDead: Bool;
    public var lastRndFrame: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.lastRndFrame = -1;
        this.mobDead = false;
        super(o, i);
        this.delayer = new Delayer(60.0);
    }

    public override function onExecute(): Bool {
        var e1: Entity;
        super.onExecute();
        var anyHit: Bool = false;
        this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
        this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        if (super.get_cycle() == 0) {
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.stoneExplosion((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 4 * 24, (owner2.cy + owner2.yr) * 24.0, 7.199999999999999, 4940167, false, 15);
        }
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
            while (e.hasNext()) {
                e1 = e.next();
                if (super.canHit(e1, null)) {
                    this.hitFromWeapon(e1);
                    anyHit = true;
                }
            }
        if (this.mobDead) {
            var hitEnm: Int = 0;
            var owner5: en.Hero = this.owner;
            if (owner5._team == null) {
                e = null;
            } else {
                var team2: tool.Team;
                team2 = owner5._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (!Std.is(e1, en.Mob)) {
                    continue;
                }
                var eMob: en.Mob;
                eMob = (cast e1 : en.Mob);
                if (super.canHit(e1, null) && e1.life > 0) {
                    this.delayer.addS(null, function(): Void {
                            if (this.item.hasAffix("Cutcutcut")) {
                                this.owner.addKillCount(null);
                                this.owner.addKillCount(null);
                            }
                            e1._level.freezeEntities(cast(this.itemInf.props.duration, Float) * 1.3, null, [en.Hero, en.SlicePart], true);
                            e1._level.freezeEntities(cast(this.itemInf.props.duration, Float) * 0.6, [en.SlicePart], null, true);
                            this.owner.setAffectS(28, cast(this.itemInf.props.duration, Float) * 1.3);
                            this.setRandomFrame();
                            var owner2: en.Hero = this.owner;
                            var ownerSpr: HSprite = this.owner.spr;
                                                        var iPoint: h2d.col.IPoint;
                            if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null && ownerSpr.frameData != null) {
                                var frameData: FrameData = ownerSpr.frameData;
                                ownerSpr.rawTile.setPosition(frameData.x, frameData.y);
                                ownerSpr.rawTile.setSize(frameData.wid, frameData.hei);
                                var realX: Float = frameData.realX;
                                var realY: Float = frameData.realY;
                                var realWid: Float = frameData.realWid;
                                var realHei: Float = frameData.realHei;
                                iPoint = new h2d.col.IPoint();
                                var pivot2: SpritePivot = ownerSpr.pivot;
                                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                                    iPoint.x = -Std.int(ownerSpr.pivot.coordX + realX);
                                    iPoint.y = -Std.int(ownerSpr.pivot.coordY + realY);
                                } else {
                                    var owner4002 = ownerSpr.pivot;
                                    if (!owner4002.isUndefined && owner4002.usingFactor) {
                                        iPoint.x = -Std.int(realWid * ownerSpr.pivot.centerFactorX + realX);
                                        iPoint.y = -Std.int(realHei * ownerSpr.pivot.centerFactorY + realY);
                                    }
                                }
                            } else {
                                var realX: Float = ownerSpr.rawTile.width;
                                var realY: Float = ownerSpr.rawTile.height;
                                iPoint = new h2d.col.IPoint();
                                var pivot3: SpritePivot = ownerSpr.pivot;
                                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                                    iPoint.x = -Std.int(ownerSpr.pivot.coordX);
                                    iPoint.y = -Std.int(ownerSpr.pivot.coordY);
                                } else {
                                    var pv1 = ownerSpr.pivot;
                                    if (!pv1.isUndefined && pv1.usingFactor) {
                                        iPoint.x = -Std.int(realX * ownerSpr.pivot.centerFactorX);
                                        iPoint.y = -Std.int(realY * ownerSpr.pivot.centerFactorY);
                                    }
                                }
                            }
                            ownerSpr.rawTile.dx = iPoint.x;
                            ownerSpr.rawTile.dy = iPoint.y;
                            var clone: h2d.Tile = ownerSpr.rawTile.clone();
                            var n: Null<Int> = 16777215;
                                                        var o: tool.OnionSkin = tool.OnionSkin.fromEntity(owner2, clone, n, cast 1, cast(this.itemInf.props.duration, Float) * 1.3, false, true, 0.6);
                            this.owner.lockControlsS(cast(this.itemInf.props.duration, Float) * 1.2);
                            this.owner._level.fx.scissorKillAnnounce((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5, 1);
                            this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/scissors_Combo.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                            this.delayer.addS(null, function() {
                            var get3: Rows.MobRow;
                            var flag: Bool;
                            var value: Null<Float>;
                            var value2: Null<Float>;
                            if (eMob._infos == null) {
                                var get2: Rows.MobRow = Data.mob.byId.get(eMob.type);
                                eMob._infos = get2;
                            }
                            var realWid: Int = eMob._infos.genTags & 1 << 2;
                            if (realWid == 0) {
                                if (eMob._infos == null) {
                                    get3 = Data.mob.byId.get(eMob.type);
                                    eMob._infos = get3;
                                }
                                flag = eMob._infos.group == 4;
                            } else {
                                flag = true;
                            }
                            if (flag) {
                                var atk: tool.atk.AttackData = this.createAttack(true);
                                (cast (e1) : en.Mob).useBodyParts = false;
                                tool.atk.AttackUtils.hit(atk, e1);
                                var life: Int = e1.life;
                                if (life <= 0) {
                                    this.createSlice(e1);
                                    value = 0.03;
                                    value2 = 0.05;
                                    if (value2 == null) {
                                        value2 = 0.1;
                                    }
                                    if (value == null) {
                                        value = 0.35;
                                    }
                                    this.owner._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                                }
                                (cast (e1) : en.Mob).useBodyParts = true;
                            } else {
                                (cast (e1) : en.Mob).useBodyParts = false;
                                e1.kill();
                                this.createSlice(e1);
                                var value3: Null<Float> = 0.03;
                                var value4: Null<Float> = 0.05;
                                if (value4 == null) {
                                    value4 = 0.1;
                                }
                                if (value3 == null) {
                                    value3 = 0.35;
                                }
                                this.owner._level.fx.customMask(16777215, cast(value3, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
                            }
                        }, cast(this.itemInf.props.duration, Float));
                    }, cast(this.itemInf.props.duration, Float) * hitEnm);
                    hitEnm++;
                }
            }
            this.mobDead = false;
        }
        return anyHit;
    }

    public function setRandomFrame(): Void {
        {
        var anim: AnimManager = this.owner.spr.get_anim();
        anim.play("scissorsAtkC", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 1.0;
        }
        }
        this.owner.spr.get_anim().suspendForF(60.0 * (cast(this.itemInf.props.duration, Float) * 1.2));
        {
        var ownerSpr: HSprite = this.owner.spr;
        var rtVisualChooser17:Int->Int = null;
        if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null) {
            var rtVisualLibrary17:SpriteLib = null;
            var groupName2: String = ownerSpr.groupName;
            var rtVisualChooser: ((Int) -> Int) = (rtVisualChooser17 == null ? Std.random : rtVisualChooser17);
            var lib2: SpriteLib = ownerSpr.lib;
            var rtVisualFirst17:Int = 0;
            if (groupName2 == null || rtVisualFirst17 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= rtVisualFirst17) {
                throw "Unknown group " + groupName2;
            }
            var currentGroup: LibGroup = (groupName2 == null ? lib2.currentGroup : lib2.groups.get(groupName2));
            var n: Int = (rtVisualChooser == null ? Std.random : rtVisualChooser)(currentGroup.frames.length);
            if (rtVisualLibrary17 != null) {
                if (rtVisualLibrary17.pages == null || rtVisualLibrary17.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName2 == null) {
                    ownerSpr.groupName = null;
                    ownerSpr.group = null;
                    ownerSpr.frameData = null;
                }
                if (ownerSpr.allocated && ownerSpr.lib != null) {
                    ownerSpr.lib.removeChild(ownerSpr);
                }
                ownerSpr.lib = rtVisualLibrary17;
                if (ownerSpr.allocated) {
                    ownerSpr.lib.addChild(ownerSpr);
                }
                if (ownerSpr.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = ownerSpr.pivot;
                    pivot2.centerFactorX = ownerSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = ownerSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (groupName2 != null && groupName2 != ownerSpr.groupName) {
                ownerSpr.groupName = groupName2;
            }
            if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null) {
                var lib4: SpriteLib;
                lib4 = ownerSpr.lib;
                var groupName3: String;
                groupName3 = ownerSpr.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib4.currentGroup : lib4.groups.get(groupName3));
                ownerSpr.group = currentGroup2;
                var lib3: SpriteLib;
                lib3 = ownerSpr.lib;
                var groupName4: String;
                groupName4 = ownerSpr.groupName;
                var currentGroup3: LibGroup = (groupName4 == null ? lib3.currentGroup : lib3.groups.get(groupName4));
                var frame: FrameData = (currentGroup3 == null ? null : currentGroup3.frames[n]);
                ownerSpr.frameData = frame;
                if (ownerSpr.frameData == null) {
                    throw 'Unknown frame: ${ownerSpr.groupName}($n)';
                }
                if (ownerSpr.rawTile == null) {
                    ownerSpr.rawTile = ownerSpr.lib.pages[ownerSpr.frameData.page].clone();
                } else {
                    ownerSpr.rawTile.setTexture(ownerSpr.lib.pages[ownerSpr.frameData.page].innerTex);
                }
                if (ownerSpr.lastPage != ownerSpr.frameData.page && ownerSpr.onPageChange != null) {
                    ownerSpr.onPageChange();
                }
                ownerSpr.lastPage = ownerSpr.frameData.page;
                ownerSpr.setFrame(n);
            } else {
                ownerSpr.setEmptyTexture();
            }
        }
        }
        if (this.lastRndFrame == -1) {
            this.lastRndFrame = this.owner.spr.frame;
        } else {
            while (this.lastRndFrame == this.owner.spr.frame) {
                var ownerSpr2: HSprite;
                ownerSpr2 = this.owner.spr;
                var rtVisualChooser95: ((Int) -> Int) = null;
                if (!ownerSpr2.destroyed && ownerSpr2.lib != null && ownerSpr2.groupName != null) {
                    var rtVisualLibrary95: SpriteLib = null;
                    var groupName5: String;
                    groupName5 = ownerSpr2.groupName;
                                                            var rtVisualChooser2: ((Int) -> Int) = (rtVisualChooser95 == null ? Std.random : rtVisualChooser95);
                    var lib5: SpriteLib;
                    lib5 = ownerSpr2.lib;
                    var rtVisualFirst95: Int = 0;
                    if (groupName5 == null || rtVisualFirst95 < 0 || !lib5.groups.exists(groupName5) || (lib5.groups.get(groupName5) : LibGroup).frames.length <= rtVisualFirst95) {
                        throw "Unknown group " + groupName5;
                    }
                    var currentGroup4: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                    var n2: Int;
                    n2 = (rtVisualChooser2 == null ? Std.random : rtVisualChooser2)(currentGroup4.frames.length);
                    if (rtVisualLibrary95 != null) {
                        if (rtVisualLibrary95.pages == null || rtVisualLibrary95.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (groupName5 == null) {
                            ownerSpr2.groupName = null;
                            ownerSpr2.group = null;
                            ownerSpr2.frameData = null;
                        }
                        if (ownerSpr2.allocated && ownerSpr2.lib != null) {
                            ownerSpr2.lib.removeChild(ownerSpr2);
                        }
                        ownerSpr2.lib = rtVisualLibrary95;
                        if (ownerSpr2.allocated) {
                            ownerSpr2.lib.addChild(ownerSpr2);
                        }
                        if (ownerSpr2.pivot.isUndefined) {
                            var pivot3: SpritePivot;
                            pivot3 = ownerSpr2.pivot;
                            pivot3.centerFactorX = ownerSpr2.lib.defaultCenterX;
                            pivot3.centerFactorY = ownerSpr2.lib.defaultCenterY;
                            pivot3.usingFactor = true;
                            pivot3.isUndefined = false;
                        }
                    }
                    if (groupName5 != null && groupName5 != ownerSpr2.groupName) {
                        ownerSpr2.groupName = groupName5;
                    }
                    if (!ownerSpr2.destroyed && ownerSpr2.lib != null && ownerSpr2.groupName != null) {
                        var lib6: SpriteLib;
                        lib6 = ownerSpr2.lib;
                        var groupName6: String;
                        groupName6 = ownerSpr2.groupName;
                        var currentGroup5: LibGroup = (groupName6 == null ? lib6.currentGroup : lib6.groups.get(groupName6));
                        ownerSpr2.group = currentGroup5;
                        var lib7: SpriteLib;
                        lib7 = ownerSpr2.lib;
                        var groupName7: String;
                        groupName7 = ownerSpr2.groupName;
                        var currentGroup6: LibGroup = (groupName7 == null ? lib7.currentGroup : lib7.groups.get(groupName7));
                        var frame2: FrameData = (currentGroup6 == null ? null : currentGroup6.frames[n2]);
                        ownerSpr2.frameData = frame2;
                        if (ownerSpr2.frameData == null) {
                            throw 'Unknown frame: ${ownerSpr2.groupName}($n2)';
                        }
                        if (ownerSpr2.rawTile == null) {
                            ownerSpr2.rawTile = ownerSpr2.lib.pages[ownerSpr2.frameData.page].clone();
                        } else {
                            ownerSpr2.rawTile.setTexture(ownerSpr2.lib.pages[ownerSpr2.frameData.page].innerTex);
                        }
                        if (ownerSpr2.lastPage != ownerSpr2.frameData.page && ownerSpr2.onPageChange != null) {
                            ownerSpr2.onPageChange();
                        }
                        ownerSpr2.lastPage = ownerSpr2.frameData.page;
                        ownerSpr2.setFrame(n2);
                    } else {
                        ownerSpr2.setEmptyTexture();
                    }
                }
            }
        }
        this.lastRndFrame = this.owner.spr.frame;
    }

    public function createAttack(critical: Bool = false): tool.atk.AttackData {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(7, true);
        atk.setTag(2, critical);
        return atk;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        if (Std.is(e, en.Mob)) {
            (cast e : en.Mob).useBodyParts = false;
        }
        var atk: tool.atk.AttackData = this.createAttack();
        tool.atk.AttackUtils.hit(atk, e);
        var flag: Bool;
        if (Std.is(e, en.Mob) && atk.isSuccess() && e.life <= 0 && !(cast e : en.Mob).isTrashMob()) {
            var mob: en.Mob = (cast e : en.Mob);
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            flag = mob._infos.genTags & (1 << (2 : UInt)) == 0;
        } else {
            flag = false;
        }
        if (flag) {
            this.mobDead = true;
            this.createSlice(e);
        }
        if (Std.is(e, en.Mob)) {
            (cast e : en.Mob).useBodyParts = true;
        }
    }

    public function createSlice(e: Entity): Void {
        var slicedPart: Array<en.SlicePart> = tool.SliceSprite.slice(e, (null : Null<Int>), null);
        var value: Float = Math.PI * 2.0;
        this.owner._level.viewport.bumpAng(Math.random() * value, 0.3);
        this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        if (slicedPart.length > 0) {
            for (sp in slicedPart) {
                var owner: en.Hero;
                owner = this.owner;
                sp.dx = 4 * ((e == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) * (0.045 + Math.random() * 0.020000000000000004);
                sp.dy = -0.4;
            }
            var slicedPart2: en.SlicePart = slicedPart[0];
            slicedPart2.dy *= 2.7;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.delayer != null && pr.Game.ME != null) {
            this.delayer.update(pr.Game.ME.tmod);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.delayer != null) {
            this.delayer.cancelEverything();
        }
    }
}
