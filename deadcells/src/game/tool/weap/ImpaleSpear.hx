// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class ImpaleSpear extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var40: Float = ownerDir * propsBump * 0.8;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var43: Int;
                var43 = (var40 > 0.0 ? 1 : -1);
                var var51: Float;
                var51 = 0.5 + (owner2.dx + owner2.bdx + (var40 < 0.0 ? -var40 : var40)) * 5.0;
                var var53: Float;
                if (owner2.get_pf() == null) {
                    var53 = 0.0;
                } else {
                    var var57: Float;
                    var57 = owner2.cx + owner2.xr;
                    var var59: Int;
                    if (var43 == -1) {
                        var59 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var59 = pf.left + pf.wid - 1 + 1;
                    }
                    var var66: Float;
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
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var71: tool.Team = owner3._team;
            e = var71.opponentsIterator.reset(var71);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var hasWall: Bool = false;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var21: Bool;
        if (!hasWall) {
            var map2: LevelMap = this.owner._level.map;
            var var38: Int = e.cx + this.owner.dir;
            var eCy: Int = e.cy;
            if (!(var38 < 0 || var38 >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[var38 + eCy * map2.wid] & 1 != 0)) {
                var map3: LevelMap;
                map3 = this.owner._level.map;
                var var56: Int;
                var56 = e.cx + this.owner.dir;
                var var59: Int;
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
        var var24: Bool;
        if (!hasWall) {
            var map4: LevelMap = this.owner._level.map;
            var var83: Int = e.cx + this.owner.dir * 2;
            var eCy2: Int = e.cy;
            if (!(var83 < 0 || var83 >= map4.wid || eCy2 < 0 || eCy2 >= map4.hei || map4.collisions[var83 + eCy2 * map4.wid] & 1 != 0)) {
                var map5: LevelMap;
                map5 = this.owner._level.map;
                var var110: Int;
                var110 = e.cx + this.owner.dir * 2;
                var var113: Int;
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
            var var191: Bool;
            if (this.owner.dir == -1) {
                var lMap2: LevelMap;
                lMap2 = pf.lMap;
                var var149: Int;
                var149 = pf.left - 1;
                var walkY2: Int;
                walkY2 = pf.walkY;
                if (!(var149 < 0 || var149 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var149 + walkY2 * lMap2.wid] & 1 != 0)) {
                    var lMap3: LevelMap;
                    lMap3 = pf.lMap;
                    var var171: Int;
                    var171 = pf.left - 1;
                    var var174: Int;
                    var174 = pf.walkY + 1;
                    var191 = !(var171 < 0 || var171 >= lMap3.wid || var174 < 0 || var174 >= lMap3.hei || lMap3.collisions[var171 + var174 * lMap3.wid] & 1 != 0);
                } else {
                    var191 = false;
                }
            } else {
                var lMap4: LevelMap;
                lMap4 = pf.lMap;
                var var199: Int;
                var199 = pf.left + pf.wid - 1 + 1;
                var walkY3: Int;
                walkY3 = pf.walkY;
                if (!(var199 < 0 || var199 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var199 + walkY3 * lMap4.wid] & 1 != 0)) {
                    var lMap5: LevelMap;
                    lMap5 = pf.lMap;
                    var var225: Int;
                    var225 = pf.left + pf.wid - 1 + 1;
                    var var228: Int;
                    var228 = pf.walkY + 1;
                    var191 = !(var225 < 0 || var225 >= lMap5.wid || var228 < 0 || var228 >= lMap5.hei || lMap5.collisions[var225 + var228 * lMap5.wid] & 1 != 0);
                } else {
                    var191 = false;
                }
            }
            if (var191) {
                var ownerDir: Int;
                ownerDir = this.owner.dir;
                var var249: Float;
                if (e.get_pf() == null) {
                    var249 = 0.0;
                } else {
                    var var252: Float;
                    var252 = e.cx + e.xr;
                    var var255: Int;
                    if (ownerDir == -1) {
                        var255 = e.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = e.get_pf();
                        var255 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var var263: Float;
                    var263 = var252 - var255;
                    var249 = (var263 < 0.0 ? -var263 : var263);
                }
                var propsLimit: Float;
                propsLimit = cast(super.get_curSkillInf().props.limit, Float);
                if (propsLimit < var249) {
                    var ownerDir2: Int;
                    ownerDir2 = this.owner.dir;
                    var var273: Float;
                    if (e.get_pf() == null) {
                        var273 = 0.0;
                    } else {
                        var var277: Float;
                        var277 = e.cx + e.xr;
                        var var280: Int;
                        if (ownerDir2 == -1) {
                            var280 = e.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = e.get_pf();
                            var280 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var var289: Float;
                        var289 = var277 - var280;
                        var273 = (var289 < 0.0 ? -var289 : var289);
                    }
                    var f: Float;
                    f = (var273 - cast(super.get_curSkillInf().props.limit, Float)) / cast(super.get_curSkillInf().props.limit, Float);
                    var ownerDir3: Int;
                    ownerDir3 = this.owner.dir;
                    var propsBump: Float;
                    propsBump = cast(super.get_curSkillInf().props.bump, Float);
                    e.bump(ownerDir3 * propsBump * (f < 0.0 ? 0.0 : (f > 1.0 ? 1.0 : f)), 0.0, null);
                }
            } else {
                var ownerDir4: Int;
                ownerDir4 = this.owner.dir;
                var propsBump2: Float;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                e.bump(ownerDir4 * propsBump2, 0.0, null);
            }
        }
    }
}
