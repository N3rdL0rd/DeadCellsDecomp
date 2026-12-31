// This file has been completely decompiled.
package tool.skill;

class SkillArea extends tool.skill.SkillEvent {
    public var area: tool.Area;
    public var noDamage: Bool;
    public var noAttack: Bool;
    public var noTrigger: Bool;
    public var noAutoHit: Bool;
    public var hasHit: Bool;

    public function new(skill: tool.skill.Skill, delay: Float, customId: String, noDamage: Bool = false, noAttack: Bool = false, noTrigger: Bool = false, noAutoHit: Bool, shape: { var icon: Rows.ItemRowIcon; var id: String; }, dir: { var icon: Rows.ItemRowIcon; var id: String; }, sizeCase: { var x: Float; var y: Float; }, offsetCase: { var x: Float; var y: Float; }) {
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
            var team: tool.Team = skillOwner._team;
            opponent = team.opponentsIterator.reset(team);
        }
        while (opponent.hasNext()) {
            var opponent2: Entity;
            opponent2 = opponent.next();
            var area: tool.Area = this.area;
            var flag: Bool;
            if (opponent2.life > 0 && !opponent2.destroyed) {
                if (opponent2.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (opponent2.cx + opponent2.xr) * 24.0 - opponent2.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (opponent2.cx + opponent2.xr) * 24.0 + opponent2.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value3 >= (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5 - opponent2.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                }
                            }
                            flag = value4 < (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5 + opponent2.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (opponent2.cx + opponent2.xr) * 24.0 - opponent2.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value6 < (opponent2.cx + opponent2.xr) * 24.0 + opponent2.radius + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value7 >= (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5 - opponent2.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                }
                            }
                            flag = value8 < (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5 + opponent2.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                            }
                        }
                        var opponentX: Float;
                        opponentX = (opponent2.cx + opponent2.xr) * 24.0;
                        var opponentCenterY: Float;
                        opponentCenterY = (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5;
                        flag = (value9 - opponentX) * (value9 - opponentX) + (value10 - opponentCenterY) * (value10 - opponentCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + opponent2.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + opponent2.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((opponent2.cx + opponent2.xr) * 24.0 >= value13 - area.widPx * 0.5 - opponent2.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (opponent2.cx + opponent2.xr) * 24.0 < value14 + area.widPx * 0.5 + opponent2.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            flag7 = (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5 >= value15 - area.heiPx * 0.5 - opponent2.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                }
                            }
                            flag = (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5 < value16 + area.heiPx * 0.5 + opponent2.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                opponents.push(opponent2);
            }
        }
        return opponents;
    }

    public function getTouchingAllies(): Array<Entity> {
        var allies: Array<Entity> = ([] : Array<Entity>);
        for (ally in this.skill.owner._team.members) {
            var area: tool.Area;
            area = this.area;
            var flag: Bool;
            if (ally.life > 0 && !ally.destroyed) {
                if (ally.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (ally.cx + ally.xr) * 24.0 - ally.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (ally.cx + ally.xr) * 24.0 + ally.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value3 >= (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 - ally.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                }
                            }
                            flag = value4 < (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 + ally.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (ally.cx + ally.xr) * 24.0 - ally.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value6 < (ally.cx + ally.xr) * 24.0 + ally.radius + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value7 >= (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 - ally.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                }
                            }
                            flag = value8 < (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 + ally.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                            }
                        }
                        var allyX: Float;
                        allyX = (ally.cx + ally.xr) * 24.0;
                        var allyCenterY: Float;
                        allyCenterY = (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5;
                        flag = (value9 - allyX) * (value9 - allyX) + (value10 - allyCenterY) * (value10 - allyCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + ally.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + ally.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((ally.cx + ally.xr) * 24.0 >= value13 - area.widPx * 0.5 - ally.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (ally.cx + ally.xr) * 24.0 < value14 + area.widPx * 0.5 + ally.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            flag7 = (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 >= value15 - area.heiPx * 0.5 - ally.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                }
                            }
                            flag = (ally.cy + ally.yr) * 24.0 - ally.hei * 0.5 < value16 + area.heiPx * 0.5 + ally.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                allies.push(ally);
            }
        }
        return allies;
    }

    public function getTouchingQuadElements(): Array<Entity> {
        var quadElements: Array<Entity> = ([] : Array<Entity>);
        for (entity in this.skill.owner._level.listCurrentQuadElements) {
            var flag: Bool;
            if (entity != this.skill.owner) {
                var area: tool.Area;
                area = this.area;
                if (entity.life > 0 && !entity.destroyed) {
                    if (entity.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = area.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (entity.cx + entity.xr) * 24.0 - entity.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (area.relativeTo == null) {
                                    value2 = area.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = area.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag2 = value2 < (entity.cx + entity.xr) * 24.0 + entity.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (area.relativeTo == null) {
                                    value3 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = area.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = area.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                    }
                                }
                                flag3 = value3 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (area.relativeTo == null) {
                                    value4 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = area.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = area.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                    }
                                }
                                flag = value4 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = area.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value5 >= (entity.cx + entity.xr) * 24.0 - entity.radius - area.widPx * 0.5) {
                                var value6: Float;
                                if (area.relativeTo == null) {
                                    value6 = area.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = area.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag4 = value6 < (entity.cx + entity.xr) * 24.0 + entity.radius + area.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value7: Float;
                                if (area.relativeTo == null) {
                                    value7 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = area.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = area.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                    }
                                }
                                flag5 = value7 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value8: Float;
                                if (area.relativeTo == null) {
                                    value8 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = area.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = area.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                    }
                                }
                                flag = value8 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var value9: Float;
                            if (area.relativeTo == null) {
                                value9 = area.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = area.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value10: Float;
                            if (area.relativeTo == null) {
                                value10 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = area.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = area.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                                }
                            }
                            var entityX: Float;
                            entityX = (entity.cx + entity.xr) * 24.0;
                            var entityCenterY: Float;
                            entityCenterY = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                            flag = (value9 - entityX) * (value9 - entityX) + (value10 - entityCenterY) * (value10 - entityCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                        } else {
                            var value13: Float;
                            if (area.relativeTo == null) {
                                value13 = area.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = area.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((entity.cx + entity.xr) * 24.0 >= value13 - area.widPx * 0.5 - entity.radius * 0.75) {
                                var value14: Float;
                                if (area.relativeTo == null) {
                                    value14 = area.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = area.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag6 = (entity.cx + entity.xr) * 24.0 < value14 + area.widPx * 0.5 + entity.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value15: Float;
                                if (area.relativeTo == null) {
                                    value15 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = area.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = area.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                flag7 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= value15 - area.heiPx * 0.5 - entity.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value16: Float;
                                if (area.relativeTo == null) {
                                    value16 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = area.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = area.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                    }
                                }
                                flag = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < value16 + area.heiPx * 0.5 + entity.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                quadElements.push(entity);
            }
        }
        return quadElements;
    }

    public function touches(e: Entity): Bool {
        var area: tool.Area = this.area;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (area.isCircle) {
                    var value: Float;
                    if (area.relativeTo == null) {
                        value = area.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = area.relativeTo;
                        value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag: Bool;
                    if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value2: Float;
                        if (area.relativeTo == null) {
                            value2 = area.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = area.relativeTo;
                            value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag = false;
                    }
                    var flag2: Bool;
                    if (flag) {
                        var value3: Float;
                        if (area.relativeTo == null) {
                            value3 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = area.relativeTo;
                                value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = area.relativeTo;
                                value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                            }
                        }
                        flag2 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag2 = false;
                    }
                    var value5: Float;
                    if (flag2) {
                        if (area.relativeTo == null) {
                            value5 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = area.relativeTo;
                                value5 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = area.relativeTo;
                                value5 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return value5 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                }
                var value6: Float;
                if (area.relativeTo == null) {
                    value6 = area.x;
                } else {
                    var relativeTo8: Entity;
                    relativeTo8 = area.relativeTo;
                    value6 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                }
                var flag3: Bool;
                if (value6 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                    var value7: Float;
                    if (area.relativeTo == null) {
                        value7 = area.x;
                    } else {
                        var relativeTo9: Entity;
                        relativeTo9 = area.relativeTo;
                        value7 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    flag3 = value7 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                } else {
                    flag3 = false;
                }
                var flag4: Bool;
                if (flag3) {
                    var value8: Float;
                    if (area.relativeTo == null) {
                        value8 = area.y;
                    } else {
                        if (area.relativeTo.affects[0].length > 0) {
                            var relativeTo10: Entity;
                            relativeTo10 = area.relativeTo;
                            value8 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                        } else {
                            var relativeTo11: Entity;
                            relativeTo11 = area.relativeTo;
                            value8 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                        }
                    }
                    flag4 = value8 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                } else {
                    flag4 = false;
                }
                var value9: Float;
                if (flag4) {
                    if (area.relativeTo == null) {
                        value9 = area.y;
                    } else {
                        if (area.relativeTo.affects[0].length > 0) {
                            var relativeTo12: Entity;
                            relativeTo12 = area.relativeTo;
                            value9 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                        } else {
                            var relativeTo13: Entity;
                            relativeTo13 = area.relativeTo;
                            value9 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                        }
                    }
                } else {
                    return false;
                }
                return value9 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
            }
            if (area.isCircle) {
                var value4: Float;
                if (area.relativeTo == null) {
                    value4 = area.x;
                } else {
                    var relativeTo14: Entity;
                    relativeTo14 = area.relativeTo;
                    value4 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                }
                var value10: Float;
                if (area.relativeTo == null) {
                    value10 = area.y;
                } else {
                    if (area.relativeTo.affects[0].length > 0) {
                        var relativeTo15: Entity;
                        relativeTo15 = area.relativeTo;
                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                    } else {
                        var relativeTo16: Entity;
                        relativeTo16 = area.relativeTo;
                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                    }
                }
                var eX: Float;
                eX = (e.cx + e.xr) * 24.0;
                var eCenterY: Float;
                eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                return (value4 - eX) * (value4 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
            }
            var value13: Float;
            if (area.relativeTo == null) {
                value13 = area.x;
            } else {
                var relativeTo17: Entity;
                relativeTo17 = area.relativeTo;
                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
            }
            var flag5: Bool;
            if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                var value14: Float;
                if (area.relativeTo == null) {
                    value14 = area.x;
                } else {
                    var relativeTo18: Entity;
                    relativeTo18 = area.relativeTo;
                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                }
                flag5 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
            } else {
                flag5 = false;
            }
            var flag6: Bool;
            if (flag5) {
                var value15: Float;
                if (area.relativeTo == null) {
                    value15 = area.y;
                } else {
                    if (area.relativeTo.affects[0].length > 0) {
                        var relativeTo19: Entity;
                        relativeTo19 = area.relativeTo;
                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                    } else {
                        var relativeTo20: Entity;
                        relativeTo20 = area.relativeTo;
                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                    }
                }
                flag6 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
            } else {
                flag6 = false;
            }
            var value16: Float;
            if (flag6) {
                if (area.relativeTo == null) {
                    value16 = area.y;
                } else {
                    if (area.relativeTo.affects[0].length > 0) {
                        var relativeTo21: Entity;
                        relativeTo21 = area.relativeTo;
                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                    } else {
                        var relativeTo22: Entity;
                        relativeTo22 = area.relativeTo;
                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                    }
                }
            } else {
                return false;
            }
            return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
        }
        return false;
    }
}
