// This file has been completely decompiled.
package tool.skill;

class SkillArea extends tool.skill.SkillEvent {
    public var area: tool.Area;
    public var noDamage: Bool;
    public var noAttack: Bool;
    public var noTrigger: Bool;
    public var noAutoHit: Bool;
    public var hasHit: Bool;

    public function new(skill: tool.skill.Skill, delay: Float, customId: String, noDamage: Bool = false, noAttack: Bool = false, noTrigger: Bool = false, noAutoHit: Bool, shape: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, dir: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, sizeCase: { var x: Float; var y: Float; }, offsetCase: { var x: Float; var y: Float; }) {
        super(skill, delay, customId, null, null);
        this.noDamage = noDamage;
        this.noAttack = noAttack;
        this.noTrigger = noTrigger;
        var wid: Float = sizeCase.x * 24.0;
        var hei: Float = sizeCase.y * 24.0;
        var halfWid: Float = wid / 2.0;
        var halfHei: Float = hei / 2.0;
        var shapeId: String = shape.id;
        switch (shapeId) {
            case "Circle":
                this.area = new tool.Area(halfWid, null);
            case "Rectangle":
                this.area = new tool.Area(wid, hei);
        }
        var offsetX: Float = offsetCase.x * 24.0;
        var offsetY: Float = offsetCase.y * 24.0;
        var dirId: String = dir.id;
        switch (dirId) {
            case "Back":
                offsetX -= halfWid;
            case "Down":
                offsetY += halfHei;
            case "Front":
                offsetX += halfWid;
            case "Up":
                offsetY -= halfHei;
        }
        this.area.setRelativePos(skill.owner, offsetX, offsetY);
    }

    public function getTouchingOpponents(): Array<Entity> {
        var opponents: Array<Entity> = ([] : Array<Entity>);
        var skillOwner: Entity = this.skill.owner;
        var opponent: tool.Team.TeamIterator;
        if (skillOwner._team == null) {
            opponent = null;
        } else {
            var var29: tool.Team = skillOwner._team;
            opponent = var29.opponentsIterator.reset(var29);
        }
        while (opponent.hasNext()) {
            var opponent1: Entity;
            opponent1 = opponent.next();
            var area2: tool.Area = this.area;
            var var34: Bool;
            if (opponent1.life > 0 && !opponent1.destroyed) {
                if (opponent1.useRectHitbox) {
                    if (area2.isCircle) {
                        var var17: Float;
                        if (area2.relativeTo == null) {
                            var17 = area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area2.relativeTo;
                            var17 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var22: Bool;
                        if (var17 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var64: Float;
                            if (area2.relativeTo == null) {
                                var64 = area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area2.relativeTo;
                                var64 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var22 = var64 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var22 = false;
                        }
                        var var26: Bool;
                        if (var22) {
                            var var95: Float;
                            if (area2.relativeTo == null) {
                                var95 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area2.relativeTo;
                                    var95 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area2.relativeTo;
                                    var95 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var26 = var95 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var26 = false;
                        }
                        if (var26) {
                            var var153: Float;
                            if (area2.relativeTo == null) {
                                var153 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area2.relativeTo;
                                    var153 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var153 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var34 = var153 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                    } else {
                        var var215: Float;
                        if (area2.relativeTo == null) {
                            var215 = area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area2.relativeTo;
                            var215 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var266: Bool;
                        if (var215 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - area2.widPx * 0.5) {
                            var var241: Float;
                            if (area2.relativeTo == null) {
                                var241 = area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area2.relativeTo;
                                var241 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var266 = var241 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + area2.widPx * 0.5;
                        } else {
                            var266 = false;
                        }
                        var var321: Bool;
                        if (var266) {
                            var var268: Float;
                            if (area2.relativeTo == null) {
                                var268 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area2.relativeTo;
                                    var268 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var268 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var321 = var268 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var321 = false;
                        }
                        if (var321) {
                            var var323: Float;
                            if (area2.relativeTo == null) {
                                var323 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var323 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var323 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var34 = var323 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var34 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var var16: Float;
                        if (area2.relativeTo == null) {
                            var16 = area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area2.relativeTo;
                            var16 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var396: Float;
                        if (area2.relativeTo == null) {
                            var396 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area2.relativeTo;
                                var396 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var396 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var var438: Float;
                        var438 = (opponent1.cx + opponent1.xr) * 24.0;
                        var var448: Float;
                        var448 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5;
                        var34 = (var16 - var438) * (var16 - var438) + (var396 - var448) * (var396 - var448) <= (area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius);
                    } else {
                        var var476: Float;
                        if (area2.relativeTo == null) {
                            var476 = area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area2.relativeTo;
                            var476 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var534: Bool;
                        if ((opponent1.cx + opponent1.xr) * 24.0 >= var476 - area2.widPx * 0.5 - opponent1.radius * 0.75) {
                            var var506: Float;
                            if (area2.relativeTo == null) {
                                var506 = area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                var506 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var534 = (opponent1.cx + opponent1.xr) * 24.0 < var506 + area2.widPx * 0.5 + opponent1.radius * 0.75;
                        } else {
                            var534 = false;
                        }
                        var var592: Bool;
                        if (var534) {
                            var var537: Float;
                            if (area2.relativeTo == null) {
                                var537 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var537 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var537 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var592 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 >= var537 - area2.heiPx * 0.5 - opponent1.radius * 0.75;
                        } else {
                            var592 = false;
                        }
                        if (var592) {
                            var var595: Float;
                            if (area2.relativeTo == null) {
                                var595 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var595 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area2.relativeTo;
                                    var595 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var34 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 < var595 + area2.heiPx * 0.5 + opponent1.radius * 0.75;
                        } else {
                            var34 = false;
                        }
                    }
                }
            } else {
                var34 = false;
            }
            if (var34) {
                opponents.push(opponent1);
            }
        }
        return opponents;
    }

    public function getTouchingAllies(): Array<Entity> {
        var allies: Array<Entity> = ([] : Array<Entity>);
        for (ally in this.skill.owner._team.members) {
            var area2: tool.Area;
            area2 = this.area;
            var var32: Bool;
            if (ally.life > 0 && !ally.destroyed) {
                if (ally.useRectHitbox) {
                    if (area2.isCircle) {
                        var var18: Float;
                        if (area2.relativeTo == null) {
                            var18 = area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area2.relativeTo;
                            var18 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var23: Bool;
                        if (var18 >= (ally.cx + ally.xr) * 24.0 - ally.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var62: Float;
                            if (area2.relativeTo == null) {
                                var62 = area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area2.relativeTo;
                                var62 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var23 = var62 < (ally.cx + ally.xr) * 24.0 + ally.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var23 = false;
                        }
                        var var25: Bool;
                        if (var23) {
                            var var93: Float;
                            if (area2.relativeTo == null) {
                                var93 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area2.relativeTo;
                                    var93 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area2.relativeTo;
                                    var93 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var25 = var93 >= (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 - ally.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            var var152: Float;
                            if (area2.relativeTo == null) {
                                var152 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area2.relativeTo;
                                    var152 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var152 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var32 = var152 < (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 + ally.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var32 = false;
                        }
                    } else {
                        var var214: Float;
                        if (area2.relativeTo == null) {
                            var214 = area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area2.relativeTo;
                            var214 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var265: Bool;
                        if (var214 >= (ally.cx + ally.xr) * 24.0 - ally.radius - area2.widPx * 0.5) {
                            var var240: Float;
                            if (area2.relativeTo == null) {
                                var240 = area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area2.relativeTo;
                                var240 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var265 = var240 < (ally.cx + ally.xr) * 24.0 + ally.radius + area2.widPx * 0.5;
                        } else {
                            var265 = false;
                        }
                        var var320: Bool;
                        if (var265) {
                            var var267: Float;
                            if (area2.relativeTo == null) {
                                var267 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area2.relativeTo;
                                    var267 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var267 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var320 = var267 >= (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 - ally.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var320 = false;
                        }
                        if (var320) {
                            var var322: Float;
                            if (area2.relativeTo == null) {
                                var322 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var322 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var322 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var32 = var322 < (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 + ally.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var32 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var var17: Float;
                        if (area2.relativeTo == null) {
                            var17 = area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area2.relativeTo;
                            var17 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var395: Float;
                        if (area2.relativeTo == null) {
                            var395 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area2.relativeTo;
                                var395 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var395 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var var437: Float;
                        var437 = (ally.cx + ally.xr) * 24.0;
                        var var447: Float;
                        var447 = (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5;
                        var32 = (var17 - var437) * (var17 - var437) + (var395 - var447) * (var395 - var447) <= (area2.widPx / 24.0 * 24.0 * 0.5 + ally.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + ally.radius);
                    } else {
                        var var475: Float;
                        if (area2.relativeTo == null) {
                            var475 = area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area2.relativeTo;
                            var475 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var533: Bool;
                        if ((ally.cx + ally.xr) * 24.0 >= var475 - area2.widPx * 0.5 - ally.radius * 0.75) {
                            var var505: Float;
                            if (area2.relativeTo == null) {
                                var505 = area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                var505 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var533 = (ally.cx + ally.xr) * 24.0 < var505 + area2.widPx * 0.5 + ally.radius * 0.75;
                        } else {
                            var533 = false;
                        }
                        var var591: Bool;
                        if (var533) {
                            var var536: Float;
                            if (area2.relativeTo == null) {
                                var536 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var536 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var536 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var591 = (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 >= var536 - area2.heiPx * 0.5 - ally.radius * 0.75;
                        } else {
                            var591 = false;
                        }
                        if (var591) {
                            var var594: Float;
                            if (area2.relativeTo == null) {
                                var594 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var594 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area2.relativeTo;
                                    var594 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var32 = (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 < var594 + area2.heiPx * 0.5 + ally.radius * 0.75;
                        } else {
                            var32 = false;
                        }
                    }
                }
            } else {
                var32 = false;
            }
            if (var32) {
                allies.push(ally);
            }
        }
        return allies;
    }

    public function getTouchingQuadElements(): Array<Entity> {
        var quadElements: Array<Entity> = ([] : Array<Entity>);
        for (entity in this.skill.owner._level.listCurrentQuadElements) {
            var var33: Bool;
            if (entity != this.skill.owner) {
                var area2: tool.Area;
                area2 = this.area;
                if (entity.life > 0 && !entity.destroyed) {
                    if (entity.useRectHitbox) {
                        if (area2.isCircle) {
                            var var19: Float;
                            if (area2.relativeTo == null) {
                                var19 = area2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = area2.relativeTo;
                                var19 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var var23: Bool;
                            if (var19 >= (entity.cx + entity.xr) * 24.0 - entity.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var64: Float;
                                if (area2.relativeTo == null) {
                                    var64 = area2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = area2.relativeTo;
                                    var64 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var23 = var64 < (entity.cx + entity.xr) * 24.0 + entity.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var23 = false;
                            }
                            var var25: Bool;
                            if (var23) {
                                var var95: Float;
                                if (area2.relativeTo == null) {
                                    var95 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = area2.relativeTo;
                                        var95 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = area2.relativeTo;
                                        var95 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                    }
                                }
                                var25 = var95 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                var var154: Float;
                                if (area2.relativeTo == null) {
                                    var154 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = area2.relativeTo;
                                        var154 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = area2.relativeTo;
                                        var154 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                    }
                                }
                                var33 = var154 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var33 = false;
                            }
                        } else {
                            var var216: Float;
                            if (area2.relativeTo == null) {
                                var216 = area2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = area2.relativeTo;
                                var216 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var var267: Bool;
                            if (var216 >= (entity.cx + entity.xr) * 24.0 - entity.radius - area2.widPx * 0.5) {
                                var var242: Float;
                                if (area2.relativeTo == null) {
                                    var242 = area2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = area2.relativeTo;
                                    var242 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var267 = var242 < (entity.cx + entity.xr) * 24.0 + entity.radius + area2.widPx * 0.5;
                            } else {
                                var267 = false;
                            }
                            var var322: Bool;
                            if (var267) {
                                var var269: Float;
                                if (area2.relativeTo == null) {
                                    var269 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = area2.relativeTo;
                                        var269 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = area2.relativeTo;
                                        var269 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                    }
                                }
                                var322 = var269 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - area2.heiPx * 0.5;
                            } else {
                                var322 = false;
                            }
                            if (var322) {
                                var var324: Float;
                                if (area2.relativeTo == null) {
                                    var324 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = area2.relativeTo;
                                        var324 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = area2.relativeTo;
                                        var324 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                    }
                                }
                                var33 = var324 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area2.heiPx * 0.5;
                            } else {
                                var33 = false;
                            }
                        }
                    } else {
                        if (area2.isCircle) {
                            var var18: Float;
                            if (area2.relativeTo == null) {
                                var18 = area2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = area2.relativeTo;
                                var18 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var var397: Float;
                            if (area2.relativeTo == null) {
                                var397 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = area2.relativeTo;
                                    var397 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = area2.relativeTo;
                                    var397 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                                }
                            }
                            var var439: Float;
                            var439 = (entity.cx + entity.xr) * 24.0;
                            var var449: Float;
                            var449 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                            var33 = (var18 - var439) * (var18 - var439) + (var397 - var449) * (var397 - var449) <= (area2.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                        } else {
                            var var477: Float;
                            if (area2.relativeTo == null) {
                                var477 = area2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = area2.relativeTo;
                                var477 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var var535: Bool;
                            if ((entity.cx + entity.xr) * 24.0 >= var477 - area2.widPx * 0.5 - entity.radius * 0.75) {
                                var var507: Float;
                                if (area2.relativeTo == null) {
                                    var507 = area2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = area2.relativeTo;
                                    var507 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var535 = (entity.cx + entity.xr) * 24.0 < var507 + area2.widPx * 0.5 + entity.radius * 0.75;
                            } else {
                                var535 = false;
                            }
                            var var593: Bool;
                            if (var535) {
                                var var538: Float;
                                if (area2.relativeTo == null) {
                                    var538 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = area2.relativeTo;
                                        var538 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = area2.relativeTo;
                                        var538 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                    }
                                }
                                var593 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= var538 - area2.heiPx * 0.5 - entity.radius * 0.75;
                            } else {
                                var593 = false;
                            }
                            if (var593) {
                                var var596: Float;
                                if (area2.relativeTo == null) {
                                    var596 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = area2.relativeTo;
                                        var596 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = area2.relativeTo;
                                        var596 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                    }
                                }
                                var33 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < var596 + area2.heiPx * 0.5 + entity.radius * 0.75;
                            } else {
                                var33 = false;
                            }
                        }
                    }
                } else {
                    var33 = false;
                }
            } else {
                var33 = false;
            }
            if (var33) {
                quadElements.push(entity);
            }
        }
        return quadElements;
    }

    public function touches(e: Entity): Bool {
        var area2: tool.Area = this.area;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (area2.isCircle) {
                    var var9: Float;
                    if (area2.relativeTo == null) {
                        var9 = area2.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = area2.relativeTo;
                        var9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                    }
                    var var14: Bool;
                    if (var9 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var var51: Float;
                        if (area2.relativeTo == null) {
                            var51 = area2.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = area2.relativeTo;
                            var51 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var14 = var51 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var14 = false;
                    }
                    var var18: Bool;
                    if (var14) {
                        var var82: Float;
                        if (area2.relativeTo == null) {
                            var82 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = area2.relativeTo;
                                var82 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = area2.relativeTo;
                                var82 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                            }
                        }
                        var18 = var82 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var18 = false;
                    }
                    var var139: Float;
                    if (var18) {
                        if (area2.relativeTo == null) {
                            var139 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = area2.relativeTo;
                                var139 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = area2.relativeTo;
                                var139 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return var139 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                }
                var var201: Float;
                if (area2.relativeTo == null) {
                    var201 = area2.x;
                } else {
                    var relativeTo8: Entity;
                    relativeTo8 = area2.relativeTo;
                    var201 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                }
                var var252: Bool;
                if (var201 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx * 0.5) {
                    var var227: Float;
                    if (area2.relativeTo == null) {
                        var227 = area2.x;
                    } else {
                        var relativeTo9: Entity;
                        relativeTo9 = area2.relativeTo;
                        var227 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                    }
                    var252 = var227 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx * 0.5;
                } else {
                    var252 = false;
                }
                var var307: Bool;
                if (var252) {
                    var var254: Float;
                    if (area2.relativeTo == null) {
                        var254 = area2.y;
                    } else {
                        if (area2.relativeTo.affects[0].length > 0) {
                            var relativeTo10: Entity;
                            relativeTo10 = area2.relativeTo;
                            var254 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                        } else {
                            var relativeTo11: Entity;
                            relativeTo11 = area2.relativeTo;
                            var254 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                        }
                    }
                    var307 = var254 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.heiPx * 0.5;
                } else {
                    var307 = false;
                }
                var var309: Float;
                if (var307) {
                    if (area2.relativeTo == null) {
                        var309 = area2.y;
                    } else {
                        if (area2.relativeTo.affects[0].length > 0) {
                            var relativeTo12: Entity;
                            relativeTo12 = area2.relativeTo;
                            var309 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                        } else {
                            var relativeTo13: Entity;
                            relativeTo13 = area2.relativeTo;
                            var309 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                        }
                    }
                } else {
                    return false;
                }
                return var309 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.heiPx * 0.5;
            }
            if (area2.isCircle) {
                var var8: Float;
                if (area2.relativeTo == null) {
                    var8 = area2.x;
                } else {
                    var relativeTo14: Entity;
                    relativeTo14 = area2.relativeTo;
                    var8 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                }
                var var382: Float;
                if (area2.relativeTo == null) {
                    var382 = area2.y;
                } else {
                    if (area2.relativeTo.affects[0].length > 0) {
                        var relativeTo15: Entity;
                        relativeTo15 = area2.relativeTo;
                        var382 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                    } else {
                        var relativeTo16: Entity;
                        relativeTo16 = area2.relativeTo;
                        var382 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                    }
                }
                var var424: Float;
                var424 = (e.cx + e.xr) * 24.0;
                var var434: Float;
                var434 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                return (var8 - var424) * (var8 - var424) + (var382 - var434) * (var382 - var434) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
            }
            var var462: Float;
            if (area2.relativeTo == null) {
                var462 = area2.x;
            } else {
                var relativeTo17: Entity;
                relativeTo17 = area2.relativeTo;
                var462 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
            }
            var var520: Bool;
            if ((e.cx + e.xr) * 24.0 >= var462 - area2.widPx * 0.5 - e.radius * 0.75) {
                var var492: Float;
                if (area2.relativeTo == null) {
                    var492 = area2.x;
                } else {
                    var relativeTo18: Entity;
                    relativeTo18 = area2.relativeTo;
                    var492 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                }
                var520 = (e.cx + e.xr) * 24.0 < var492 + area2.widPx * 0.5 + e.radius * 0.75;
            } else {
                var520 = false;
            }
            var var578: Bool;
            if (var520) {
                var var523: Float;
                if (area2.relativeTo == null) {
                    var523 = area2.y;
                } else {
                    if (area2.relativeTo.affects[0].length > 0) {
                        var relativeTo19: Entity;
                        relativeTo19 = area2.relativeTo;
                        var523 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                    } else {
                        var relativeTo20: Entity;
                        relativeTo20 = area2.relativeTo;
                        var523 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                    }
                }
                var578 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var523 - area2.heiPx * 0.5 - e.radius * 0.75;
            } else {
                var578 = false;
            }
            var var581: Float;
            if (var578) {
                if (area2.relativeTo == null) {
                    var581 = area2.y;
                } else {
                    if (area2.relativeTo.affects[0].length > 0) {
                        var relativeTo21: Entity;
                        relativeTo21 = area2.relativeTo;
                        var581 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                    } else {
                        var relativeTo22: Entity;
                        relativeTo22 = area2.relativeTo;
                        var581 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                    }
                }
            } else {
                return false;
            }
            return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var581 + area2.heiPx * 0.5 + e.radius * 0.75;
        }
        return false;
    }
}
