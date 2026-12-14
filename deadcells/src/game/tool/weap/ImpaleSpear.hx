// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class ImpaleSpear extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        var var43: Int;
        var var51: Float;
        var var53: Float;
        var var57: Float;
        var var59: Int;
        var pf: Platform;
        var var66: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var40: Float = ownerDir * propsBump * 0.8;
            if (owner2.life > 0 && !owner2.destroyed) {
                var43 = (var40 > 0.0 ? 1 : -1);
                var51 = 0.5 + (owner2.dx + owner2.bdx + (var40 < 0.0 ? -var40 : var40)) * 5.0;
                if (owner2.get_pf() == null) {
                    var53 = 0.0;
                } else {
                    var57 = owner2.cx + owner2.xr;
                    if (var43 == -1) {
                        var59 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var59 = pf.left + pf.wid - 1 + 1;
                    }
                    var66 = var57 - var59;
                    var53 = (var66 < 0.0 ? -var66 : var66);
                }
                if (var51 < var53) {
                    owner2.bump(var40, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var71: tool.Team = owner3._team;
            e = var71.opponentsIterator.reset(var71);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var map3: LevelMap;
        var var56: Int;
        var var59: Int;
        var var21: Bool;
        var map5: LevelMap;
        var var110: Int;
        var var113: Int;
        var var24: Bool;
        var lMap2: LevelMap;
        var var149: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var171: Int;
        var var174: Int;
        var var191: Bool;
        var lMap4: LevelMap;
        var var199: Int;
        var walkY3: Int;
        var lMap5: LevelMap;
        var var225: Int;
        var var228: Int;
        var ownerDir: Int;
        var var249: Float;
        var var252: Float;
        var var255: Int;
        var pf2: Platform;
        var var263: Float;
        var propsLimit: Float;
        var ownerDir2: Int;
        var var273: Float;
        var var277: Float;
        var var280: Int;
        var pf3: Platform;
        var var289: Float;
        var f: Float;
        var ownerDir3: Int;
        var propsBump: Float;
        var ownerDir4: Int;
        var propsBump2: Float;
        super.hitFromWeapon(e, _cycle);
        var hasWall: Bool = false;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        if (!hasWall) {
            var map2: LevelMap = this.owner._level.map;
            var var38: Int = e.cx + this.owner.dir;
            var eCy: Int = e.cy;
            if (!(var38 < 0 || var38 >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[var38 + eCy * map2.wid] & 1 != 0)) {
                map3 = this.owner._level.map;
                var56 = e.cx + this.owner.dir;
                var59 = e.cy - 1;
                var21 = var56 < 0 || var56 >= map3.wid || var59 < 0 || var59 >= map3.hei || map3.collisions[var56 + var59 * map3.wid] & 1 != 0;
            } else {
                var21 = true;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            hasWall = true;
        }
        if (!hasWall) {
            var map4: LevelMap = this.owner._level.map;
            var var83: Int = e.cx + this.owner.dir * 2;
            var eCy2: Int = e.cy;
            if (!(var83 < 0 || var83 >= map4.wid || eCy2 < 0 || eCy2 >= map4.hei || map4.collisions[var83 + eCy2 * map4.wid] & 1 != 0)) {
                map5 = this.owner._level.map;
                var110 = e.cx + this.owner.dir * 2;
                var113 = e.cy - 1;
                var24 = var110 < 0 || var110 >= map5.wid || var113 < 0 || var113 >= map5.hei || map5.collisions[var110 + var113 * map5.wid] & 1 != 0;
            } else {
                var24 = true;
            }
        } else {
            var24 = false;
        }
        if (var24 && (this.owner.dir == 1 && e.xr >= 0.4 || this.owner.dir == -1 && e.xr <= 0.6)) {
            hasWall = true;
        }
        atk.setTag(2, hasWall);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.get_curSkillInf().props.bump != null && e.get_pf() != null) {
            var pf: Platform = e.get_pf();
            if (this.owner.dir == -1) {
                lMap2 = pf.lMap;
                var149 = pf.left - 1;
                walkY2 = pf.walkY;
                if (!(var149 < 0 || var149 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var149 + walkY2 * lMap2.wid] & 1 != 0)) {
                    lMap3 = pf.lMap;
                    var171 = pf.left - 1;
                    var174 = pf.walkY + 1;
                    var191 = !(var171 < 0 || var171 >= lMap3.wid || var174 < 0 || var174 >= lMap3.hei || lMap3.collisions[var171 + var174 * lMap3.wid] & 1 != 0);
                } else {
                    var191 = false;
                }
            } else {
                lMap4 = pf.lMap;
                var199 = pf.left + pf.wid - 1 + 1;
                walkY3 = pf.walkY;
                if (!(var199 < 0 || var199 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var199 + walkY3 * lMap4.wid] & 1 != 0)) {
                    lMap5 = pf.lMap;
                    var225 = pf.left + pf.wid - 1 + 1;
                    var228 = pf.walkY + 1;
                    var191 = !(var225 < 0 || var225 >= lMap5.wid || var228 < 0 || var228 >= lMap5.hei || lMap5.collisions[var225 + var228 * lMap5.wid] & 1 != 0);
                } else {
                    var191 = false;
                }
            }
            if (var191) {
                ownerDir = this.owner.dir;
                if (e.get_pf() == null) {
                    var249 = 0.0;
                } else {
                    var252 = e.cx + e.xr;
                    if (ownerDir == -1) {
                        var255 = e.get_pf().left;
                    } else {
                        pf2 = e.get_pf();
                        var255 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var263 = var252 - var255;
                    var249 = (var263 < 0.0 ? -var263 : var263);
                }
                propsLimit = cast(super.get_curSkillInf().props.limit, Float);
                if (propsLimit < var249) {
                    ownerDir2 = this.owner.dir;
                    if (e.get_pf() == null) {
                        var273 = 0.0;
                    } else {
                        var277 = e.cx + e.xr;
                        if (ownerDir2 == -1) {
                            var280 = e.get_pf().left;
                        } else {
                            pf3 = e.get_pf();
                            var280 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var289 = var277 - var280;
                        var273 = (var289 < 0.0 ? -var289 : var289);
                    }
                    f = (var273 - cast(super.get_curSkillInf().props.limit, Float)) / cast(super.get_curSkillInf().props.limit, Float);
                    ownerDir3 = this.owner.dir;
                    propsBump = cast(super.get_curSkillInf().props.bump, Float);
                    e.bump(ownerDir3 * propsBump * (f < 0.0 ? 0.0 : (f > 1.0 ? 1.0 : f)), 0.0, null);
                }
            } else {
                ownerDir4 = this.owner.dir;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                e.bump(ownerDir4 * propsBump2, 0.0, null);
            }
        }
    }
}
