// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Mob as Pkg_level_LevelTypes_Mob;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class WallEgg extends en.Interactive {
    public static var HATCH_DURATION: Float = 0.7;
    public static var __eclids: Array<Int> = [35915, 47977, 38538];

    public var links: Array<HSprite>;
    public var gibs: Array<{ var e: HSprite; var sy: Float; }>;
    public var veins: Array<HSprite>;
    public var core2: HSprite;
    @:s public var mobData: Pkg_level_LevelTypes_Mob;

    public function new(l: pr.Level, cx: Int, cy: Int, m: Pkg_level_LevelTypes_Mob) {
        super(l, cx, cy);
        this.mobData = m;
        this.hei = 26.400000000000002;
        this.radius = this.hei * 0.5;
        this.hasGravity = false;
        super.set_targetable(false);
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(cx, cy, 9) : Array<h2d.col.IPoint>));
        dh.keepOnly(function(element1) {
            var hasColl: Bool;
            if (!(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y))) {
                var hasColl2: Bool;
                if (!(((this._level == null ? null : this._level.map)).hasColl((element1.x - 1), element1.y))) {
                    hasColl2 = ((this._level == null ? null : this._level.map)).hasColl((element1.x + 1), element1.y);
                } else {
                    hasColl2 = true;
                }
                var hasColl3: Bool;
                if (!hasColl2) {
                    hasColl3 = ((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y - 1));
                } else {
                    hasColl3 = true;
                }
                if (!hasColl3) {
                    hasColl = ((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y + 1));
                } else {
                    hasColl = true;
                }
            } else {
                hasColl = false;
            }
            return hasColl;
        });
        for (e in (cast this._level.entitiesByClass.get(35915) : Array<en.inter.WallEgg>)) {
            if (e != this) {
                dh.remove(function(element2) return element2.x == e.cx && element2.y == e.cy);
            }
        }
        dh.remove(function(element3) {
            var y5: Int = element3.y;
            return ((this._level == null ? null : this._level.map)).getGroundY(element3.x, y5) - y5 > 7;
        });
        dh.score(function(element4) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var x5: Int = element4.x;
            var y6: Int = element4.y;
            var cellToRoom: Int;
            if (this._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                cellToRoom = ((cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1));
            }
            return ((x5 >= 0 && x5 < levelMap.wid && y6 >= 0 && y6 < levelMap.hei ? levelMap.cellToRoom[x5 + y6 * levelMap.wid] : -1)) != cellToRoom ? -10.0 : 0.0;
        });
        dh.score(function(element5) return this.sightCheckCase(element5.x, element5.y, (null : Null<Int>)) ? 10.0 : 0.0);
        dh.score(function(element6) {
            return ((this._level == null ? null : this._level.map)).hasColl(element6.x, (element6.y + 1)) ? 2.0 : 0.0;
        });
        dh.score(function(element7) {
            var result: Float;
            if (((this._level == null ? null : this._level.map)).hasColl((element7.x - 1), element7.y)) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var leftElementX: Int = element7.x - 1;
                var y8: Int = element7.y;
                var flag: Bool;
                if (leftElementX >= 0 && leftElementX < levelMap3.wid && y8 >= 0 && y8 < levelMap3.hei) {
                    if (levelMap3.collisions[leftElementX + y8 * levelMap3.wid] & 8 != 0) {
                        if (levelMap3.hasColl(leftElementX, y8 + 1)) {
                            flag = ({ var probeY: Int = y8 - 1; leftElementX >= 0 && leftElementX < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[leftElementX + probeY * levelMap3.wid] & 512 != 0; });
                        } else {
                            flag = true;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                result = (!flag ? 6.0 : 4.0);
            } else {
                result = 0.0;
            }
            return result;
        });
        dh.score(function(element8) {
            var result2: Float;
            if (((this._level == null ? null : this._level.map)).hasColl((element8.x + 1), element8.y)) {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var rightElementX: Int = element8.x + 1;
                var y10: Int = element8.y;
                var flag2: Bool;
                if (rightElementX >= 0 && rightElementX < levelMap4.wid && y10 >= 0 && y10 < levelMap4.hei) {
                    if (levelMap4.collisions[rightElementX + y10 * levelMap4.wid] & 8 != 0) {
                        if (levelMap4.hasColl(rightElementX, y10 + 1)) {
                            flag2 = ({ var probeY: Int = y10 - 1; rightElementX >= 0 && rightElementX < levelMap4.wid && probeY >= 0 && probeY < levelMap4.hei && levelMap4.collisions[rightElementX + probeY * levelMap4.wid] & 512 != 0; });
                        } else {
                            flag2 = true;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                result2 = (!flag2 ? 6.0 : 4.0);
            } else {
                result2 = 0.0;
            }
            return result2;
        });
        dh.score(function(element9) {
            var result3: Float;
            if (((this._level == null ? null : this._level.map)).hasColl(element9.x, (element9.y - 1))) {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                var x8: Int = element9.x;
                var aboveElementY: Int = element9.y - 1;
                var flag3: Bool;
                if (x8 >= 0 && x8 < levelMap5.wid && aboveElementY >= 0 && aboveElementY < levelMap5.hei) {
                    if (levelMap5.collisions[x8 + aboveElementY * levelMap5.wid] & 8 != 0) {
                        if (levelMap5.hasColl(x8, aboveElementY + 1)) {
                            flag3 = ({ var probeY: Int = aboveElementY - 1; x8 >= 0 && x8 < levelMap5.wid && probeY >= 0 && probeY < levelMap5.hei && levelMap5.collisions[x8 + probeY * levelMap5.wid] & 512 != 0; });
                        } else {
                            flag3 = true;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
                result3 = (!flag3 ? 6.0 : 4.0);
            } else {
                result3 = 0.0;
            }
            return result3;
        });
        dh.score(function(element10) {
            var cellX: Float = this.cx + this.xr;
            var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value3: Float = element10.x + 0.5;
            var value4: Float = element10.y + 0.5;
            return -Math.sqrt((cellX - value3) * (cellX - value3) + (centerY - value4) * (centerY - value4)) / 5.0;
        });
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt != null) {
            super.setPosCase(pt.x, pt.y, null, null);
        }
    }

    public override function initGfx(): Void {
        var owner=this;
        super.initGfx();
        var c: Int = 5725240;
        super.initSprite(Assets.gameElements, (this.mobData == null ? "wallEggOpen" : "wallEgg"), 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainFrontWalls");
        var spr: HSprite = this.spr;
        var rotation: Float = Math.random() * 6.28;
        spr.posChanged = true;
        @:bypassAccessor spr.rotation = rotation;
        {    super.colorize(c, null);
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var str: String = (this.mobData == null ? "wallEggOpen" : "wallEgg");
            var rpParent8: h2d.Object = null;
            var picker:Int->Int = null;
            var rpFrame8: Int = 0;
            if (str == null || rpFrame8 < 0 || !assetsGameElements2.groups.exists(str) || (assetsGameElements2.groups.get(str) : LibGroup).frames.length <= rpFrame8) {
                throw "Unknown group " + str;
            }
            var currentGroup: LibGroup = (str == null ? assetsGameElements2.currentGroup : assetsGameElements2.groups.get(str));
            var n2: Null<Int> = (picker == null ? Std.random : picker)(currentGroup.frames.length);
            var rpSmooth8: Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            var hSprite: HSprite = new HSprite(assetsGameElements2, str, n2);
            if (rpParent8 != null) {
                rpParent8.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (rpSmooth8 != null) {
                hSprite.smooth = rpSmooth8;
            }
            this.core2 = hSprite;
            var core2Pivot: SpritePivot = this.core2.pivot;
            core2Pivot.centerFactorX = 0.5;
            core2Pivot.centerFactorY = 0.5;
            core2Pivot.usingFactor = true;
            core2Pivot.isUndefined = false;
            this._level.scroller.addChildAt(this.core2, Const.DP_FOREGROUND);
            this.core2.blendMode = h2d.BlendMode.None;
            var core: HSprite = this.core2;
            var rotation2: Float = this.spr.rotation + (1.57 + Math.random() * 1.57) * (Std.random(2) * 2 - 1);
            core.posChanged = true;
            @:bypassAccessor core.rotation = rotation2;
            this._level.lDisp.applyLayerConf(this.core2, "MainFrontWalls");
            var core2Color: h3d.Vector = this.core2.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n3: Int = Std.int(cast(value, Float) * 255.0) << 24 | c;
            @:bypassAccessor core2Color.x = (n3 >> 16 & 255) / 255.0;
            @:bypassAccessor core2Color.y = (n3 >> 8 & 255) / 255.0;
            core2Color.z = (n3 & 255) / 255.0;
            core2Color.w = (n3 >>> 24) / 255.0;}
        this.links = ([] : Array<HSprite>);
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var marks: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        Bresenham.iterateDisc(this.cx,this.cy,4,function(x:Int,y:Int) {
            var map=this._level==null ? null : this._level.map;
            var fresh:Bool;
            if(map.hasColl(x,y)) {
                var map2=this._level==null ? null : this._level.map;
                var key=Const.coordId(x,y);
                fresh=!marks.exists(key);
            } else fresh=false;
            if(fresh){
                var map3=this._level==null ? null : this._level.map;
                var key=Const.coordId(x,y);
                marks.set(key,true);
                pts.push(new tool.CPoint(x,y));
            }
        });
        var dh = new tool.DecisionHelper<tool.CPoint>(pts);
        for(idx in 0...dh.elementsCount){
            if(!dh.all[idx].out){
                var pt=dh.all[idx].item;
                var m=owner._level==null?null:owner._level.map;
                var x=pt.cx;
                var y=pt.cy;
                var down = if(x >= 0 && x < m.wid && y >= 0 && y < m.hei) {
                    if (m.collisions[x+y*m.wid] & 8 != 0){
                        var by=y+1;
                        if(m.hasColl(x,by)) {
                            var ay=y-1;
                            x>=0 && x<m.wid && ay>=0 && ay<m.hei && m.collisions[x+ay*m.wid]&512!=0;
                        } else true;
                    } else false;
                } else false;
                dh.all[idx].score += down ? -2.0 : 0.0;
            }
        }
        for(idx in 0...dh.elementsCount) {
            if(!dh.all[idx].out){
                var pt=dh.all[idx].item;
                var x=owner.cx+owner.xr;
                var y=owner.cy+owner.yr-0.020833333333333332*owner.hei;
                var px=pt.cx+0.5;
                var py=pt.cy+0.5;
                dh.all[idx].score+= -Math.sqrt((x-px)*(x-px)+(y-py)*(y-py));
            }
        }
        for(idx in 0...dh.elementsCount){
            if(!dh.all[idx].out){
                dh.all[idx].score+=dh.all[idx].item.cy<owner.cy?0.5:0.;
            }
        }
        {
            var e: HSprite;
            for(i in 0...5){
                var pt=dh.getBest();
                if (pt != null) {
                    var tx=(pt.cx+0.5)*24.0+Math.random()*12.0*(Std.random(2)*2-1);var ty=(pt.cy+0.5)*24.0+Math.random()*12.0*(Std.random(2)*2-1);
                    for(idx in 0...dh.elementsCount) if(!dh.all[idx].out && dh.all[idx].item == pt) dh.all[idx].out=true;
                    var assetsGameElements: SpriteLib = Assets.gameElements;
                    var rpParent7: h2d.Object = null;
                    var picker:Int->Int = null;
                    var rpFrame7: Int = 0;
                    if (rpFrame7 < 0 || !assetsGameElements.groups.exists("eggLink") || (assetsGameElements.groups.get("eggLink") : LibGroup).frames.length <= rpFrame7) {
                        throw "Unknown group " + "eggLink";
                    }
                    var picker2: ((Int) -> Int) = (picker == null ? Std.random : picker);
                    var n4:Null<Int>=picker2((assetsGameElements.groups.get("eggLink"):LibGroup).frames.length);
                    var rpSmooth7: Null<Bool> = null;
                    if (n4 == null) {
                        n4 = 0;
                    }
                    e = new HSprite(assetsGameElements, "eggLink", n4);
                    if (rpParent7 != null) {
                        rpParent7.addChild(e);
                    }
                    var ePivot3: SpritePivot = e.pivot;
                    ePivot3.centerFactorX = 0.0;
                    ePivot3.centerFactorY = 0.0;
                    ePivot3.usingFactor = true;
                    ePivot3.isUndefined = false;
                    if (rpSmooth7 != null) {
                        e.smooth = rpSmooth7;
                    }
                    this._level.scroller.addChildAt(e,Const.DP_FOREGROUND); e.blendMode=h2d.BlendMode.None; this._level.lDisp.applyLayerConf(e,"MainFrontWalls");
                    var ePivot4: SpritePivot = e.pivot;
                    ePivot4.centerFactorX = 0.05;
                    ePivot4.centerFactorY = 0.5;
                    ePivot4.usingFactor = true;
                    ePivot4.isUndefined = false;
                    var newX=(this.cx+this.xr)*24.0+Math.random()*6.0*(Std.random(2)*2-1);
                    var newY=(this.cy+this.yr)*24.0-this.hei*0.5+Math.random()*5.0*(Std.random(2)*2-1);
                    e.posChanged=true; @:bypassAccessor e.x=newX; e.posChanged=true; @:bypassAccessor e.y=newY;
                    var eY: Float = e.y;
                    var diff: Float = ty - eY;
                    var eX: Float = e.x;
                    var rotation3: Float = Math.atan2(diff, tx - eX);
                    e.posChanged = true;
                    @:bypassAccessor e.rotation = rotation3;
                    var eX2: Float = e.x;
                    var eY2: Float = e.y;
                    var dist: Float = Math.sqrt((eX2 - tx) * (eX2 - tx) + (eY2 - ty) * (eY2 - ty));
                    var iPoint: h2d.col.IPoint; var width:Int;
                    if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                        var eFrameData: FrameData = e.frameData;
                        e.rawTile.setPosition(eFrameData.x,eFrameData.y);e.rawTile.setSize(eFrameData.wid,eFrameData.hei);var width:Int;
                        width = eFrameData.realX;
                        var width2: Float = width;
                        width = eFrameData.realY;
                        var width3: Float = width;
                        width = eFrameData.realWid;
                        var width4: Float = width;
                        width = eFrameData.realHei;
                        var width5: Float = width;
                        iPoint = new h2d.col.IPoint();
                        var rpPivot = e.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            var ePivot: SpritePivot = e.pivot;
                            width = Std.int(ePivot.coordX + width2);
                            width = -width;
                            @:bypassAccessor iPoint.x = width;
                            var ePivot5: SpritePivot = e.pivot;
                            width = Std.int(ePivot5.coordY + width3);
                            width = -width;
                            @:bypassAccessor iPoint.y = width;
                        } else {
                            var rpPivot2 = e.pivot;
                            if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                                var ePivot2: SpritePivot = e.pivot;
                                width = Std.int(width4 * ePivot2.centerFactorX + width2);
                                width = -width;
                                @:bypassAccessor iPoint.x = width;
                                var ePivot6: SpritePivot = e.pivot;
                                width = Std.int(width5 * ePivot6.centerFactorY + width3);
                                width = -width;
                                @:bypassAccessor iPoint.y = width;
                            }
                        }
                    } else {
                        var eRawTile: h2d.Tile = e.rawTile;
                        width = eRawTile.width;
                        var width6: Float = width;
                        var eRawTile2: h2d.Tile = e.rawTile;
                        width = eRawTile2.height;
                        var width7: Float = width;
                        iPoint = new h2d.col.IPoint();
                        var rpPivot3 = e.pivot;
                        if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                            var ePivot7: SpritePivot = e.pivot;
                            width = Std.int(ePivot7.coordX);
                            width = -width;
                            @:bypassAccessor iPoint.x = width;
                            var ePivot8: SpritePivot = e.pivot;
                            width = Std.int(ePivot8.coordY);
                            width = -width;
                            @:bypassAccessor iPoint.y = width;
                        } else {
                            var rpPivot4 = e.pivot;
                            if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                                var ePivot9: SpritePivot = e.pivot;
                                width = Std.int(width6 * ePivot9.centerFactorX);
                                width = -width;
                                @:bypassAccessor iPoint.x = width;
                                var ePivot10: SpritePivot = e.pivot;
                                width = Std.int(width7 * ePivot10.centerFactorY);
                                width = -width;
                                @:bypassAccessor iPoint.y = width;
                            }
                        }
                    }
                    e.rawTile.dx=iPoint.x;e.rawTile.dy=iPoint.y;
                    e.posChanged = true;
                    var eRawTile5: h2d.Tile = e.rawTile;
                    var width = eRawTile5.width;
                    @:bypassAccessor e.scaleX = dist / width;
                    var eColor: h3d.Vector = e.color;
                    var value4: Null<Float> = 1.0;
                    if (value4 == null) {
                        value4 = 1.0;
                    }
                    var col=Std.int(cast(value4, Float)*255.0)<<24|c;
                    @:bypassAccessor eColor.x = (col >> 16 & 255) / 255.0;
                    @:bypassAccessor eColor.y = (col >> 8 & 255) / 255.0;
                    eColor.z = (col & 255) / 255.0;
                    eColor.w = (col >>> 24) / 255.0;
                    this.links.push(e);
                }
            }}
        this._level.scroller.over(this.core2);
        this._level.scroller.over(this.spr);
        this.veins = ([] : Array<HSprite>);
        {    var assetsGameElements3: SpriteLib = Assets.gameElements;
            var rpParent6: h2d.Object = null;
            var picker:Int->Int = null;
            var rpFrame6: Int = 0;
            if (rpFrame6 < 0 || !assetsGameElements3.groups.exists("wallEggVein") || (assetsGameElements3.groups.get("wallEggVein") : LibGroup).frames.length <= rpFrame6) {
                throw "Unknown group " + "wallEggVein";
            }
            var picker3: ((Int) -> Int) = (picker == null ? Std.random : picker);
            var n5: Null<Int> = picker3((assetsGameElements3.groups.get("wallEggVein") : LibGroup).frames.length);
            var rpSmooth6: Null<Bool> = null;
            if (n5 == null) {
                n5 = 0;
            }
            var e = new HSprite(assetsGameElements3, "wallEggVein", n5);
            if (rpParent6 != null) {
                rpParent6.addChild(e);
            }
            var ePivot11: SpritePivot = e.pivot;
            ePivot11.centerFactorX = 0.0;
            ePivot11.centerFactorY = 0.0;
            ePivot11.usingFactor = true;
            ePivot11.isUndefined = false;
            if (rpSmooth6 != null) {
                e.smooth = rpSmooth6;
            }
            this.veins.push(e);
            var ePivot12: SpritePivot = e.pivot;
            ePivot12.centerFactorX = 0.5;
            ePivot12.centerFactorY = 0.5;
            ePivot12.usingFactor = true;
            ePivot12.isUndefined = false;
            var eColor2: h3d.Vector = e.color;
            var value5: Null<Float> = 1.0;
            if (value5 == null) {
                value5 = 1.0;
            }
            var color = Std.int(cast(value5, Float) * 255.0) << 24 | 14100572;
            @:bypassAccessor eColor2.x = (color >> 16 & 255) / 255.0;
            @:bypassAccessor eColor2.y = (color >> 8 & 255) / 255.0;
            eColor2.z = (color & 255) / 255.0;
            eColor2.w = (color >>> 24) / 255.0;
            var x2: Float = (this.cx + this.xr) * 24.0 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            var y2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            e.posChanged = true;
            @:bypassAccessor e.x = x2;
            e.posChanged = true;
            @:bypassAccessor e.y = y2;
            var rotation4: Float = Math.random() * 6.28;
            e.posChanged = true;
            @:bypassAccessor e.rotation = rotation4;
            var scaleX: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
            e.posChanged = true;
            @:bypassAccessor e.scaleX = scaleX;
            var scaleY: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
            e.posChanged = true;
            @:bypassAccessor e.scaleY = scaleY;
            e.alpha = 0.3 + Math.random() * 0.3;
            this._level.scroller.addChildAt(e, Const.DP_FOREGROUND);}
        {    var assetsGameElements4: SpriteLib = Assets.gameElements;
            var rpParent5: h2d.Object = null;
            var picker:Int->Int = null;
            var rpFrame5: Int = 0;
            if (rpFrame5 < 0 || !assetsGameElements4.groups.exists("wallEggVein") || (assetsGameElements4.groups.get("wallEggVein") : LibGroup).frames.length <= rpFrame5) {
                throw "Unknown group " + "wallEggVein";
            }
            var picker4: ((Int) -> Int) = (picker == null ? Std.random : picker);
            var n6: Null<Int> = picker4((assetsGameElements4.groups.get("wallEggVein") : LibGroup).frames.length);
            var rpSmooth5: Null<Bool> = null;
            if (n6 == null) {
                n6 = 0;
            }
            var e1: HSprite = new HSprite(assetsGameElements4, "wallEggVein", n6);
            if (rpParent5 != null) {
                rpParent5.addChild(e1);
            }
            var e1Pivot: SpritePivot = e1.pivot;
            e1Pivot.centerFactorX = 0.0;
            e1Pivot.centerFactorY = 0.0;
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (rpSmooth5 != null) {
                e1.smooth = rpSmooth5;
            }
            this.veins.push(e1);
            var e1Pivot2: SpritePivot = e1.pivot;
            e1Pivot2.centerFactorX = 0.5;
            e1Pivot2.centerFactorY = 0.5;
            e1Pivot2.usingFactor = true;
            e1Pivot2.isUndefined = false;
            var e1Color: h3d.Vector = e1.color;
            var value7: Null<Float> = 1.0;
            if (value7 == null) {
                value7 = 1.0;
            }
            var width = Std.int(cast(value7, Float) * 255.0) << 24 | 14100572;
            @:bypassAccessor e1Color.x = (width >> 16 & 255) / 255.0;
            @:bypassAccessor e1Color.y = (width >> 8 & 255) / 255.0;
            e1Color.z = (width & 255) / 255.0;
            e1Color.w = (width >>> 24) / 255.0;
            var x3: Float = (this.cx + this.xr) * 24.0 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            var y3: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            e1.posChanged = true;
            @:bypassAccessor e1.x = x3;
            e1.posChanged = true;
            @:bypassAccessor e1.y = y3;
            var rotation5: Float = Math.random() * 6.28;
            e1.posChanged = true;
            @:bypassAccessor e1.rotation = rotation5;
            var scaleX2: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
            e1.posChanged = true;
            @:bypassAccessor e1.scaleX = scaleX2;
            var scaleY2: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
            e1.posChanged = true;
            @:bypassAccessor e1.scaleY = scaleY2;
            e1.alpha = 0.3 + Math.random() * 0.3;
            this._level.scroller.addChildAt(e1, Const.DP_FOREGROUND);}
        {    var assetsGameElements5: SpriteLib = Assets.gameElements;
            var rpParent4: h2d.Object = null;
            var picker:Int->Int = null;
            var rpFrame4: Int = 0;
            if (rpFrame4 < 0 || !assetsGameElements5.groups.exists("wallEggVein") || (assetsGameElements5.groups.get("wallEggVein") : LibGroup).frames.length <= rpFrame4) {
                throw "Unknown group " + "wallEggVein";
            }
            var picker5: ((Int) -> Int) = (picker == null ? Std.random : picker);
            var n7: Null<Int> = picker5((assetsGameElements5.groups.get("wallEggVein") : LibGroup).frames.length);
            var rpSmooth4: Null<Bool> = null;
            if (n7 == null) {
                n7 = 0;
            }
            var e11: HSprite = new HSprite(assetsGameElements5, "wallEggVein", n7);
            if (rpParent4 != null) {
                rpParent4.addChild(e11);
            }
            var e11Pivot: SpritePivot = e11.pivot;
            e11Pivot.centerFactorX = 0.0;
            e11Pivot.centerFactorY = 0.0;
            e11Pivot.usingFactor = true;
            e11Pivot.isUndefined = false;
            if (rpSmooth4 != null) {
                e11.smooth = rpSmooth4;
            }
            this.veins.push(e11);
            var e11Pivot2: SpritePivot = e11.pivot;
            e11Pivot2.centerFactorX = 0.5;
            e11Pivot2.centerFactorY = 0.5;
            e11Pivot2.usingFactor = true;
            e11Pivot2.isUndefined = false;
            var e11Color: h3d.Vector = e11.color;
            var value10: Null<Float> = 1.0;
            if (value10 == null) {
                value10 = 1.0;
            }
            var n8: Int = Std.int(cast(value10, Float) * 255.0) << 24 | 14100572;
            @:bypassAccessor e11Color.x = (n8 >> 16 & 255) / 255.0;
            @:bypassAccessor e11Color.y = (n8 >> 8 & 255) / 255.0;
            e11Color.z = (n8 & 255) / 255.0;
            e11Color.w = (n8 >>> 24) / 255.0;
            var x4: Float = (this.cx + this.xr) * 24.0 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            var y4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 4.0 * (Std.random(2) * 2 - 1);
            e11.posChanged = true;
            @:bypassAccessor e11.x = x4;
            e11.posChanged = true;
            @:bypassAccessor e11.y = y4;
            var rotation6: Float = Math.random() * 6.28;
            e11.posChanged = true;
            @:bypassAccessor e11.rotation = rotation6;
            var scaleX3: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
            e11.posChanged = true;
            @:bypassAccessor e11.scaleX = scaleX3;
            var scaleY3: Float = (0.8 + Math.random() * 0.30000000000000004) * (Std.random(2) * 2 - 1);
            e11.posChanged = true;
            @:bypassAccessor e11.scaleY = scaleY3;
            e11.alpha = 0.3 + Math.random() * 0.3;
            this._level.scroller.addChildAt(e11, Const.DP_FOREGROUND);}
        this.gibs = ([] : Array<{ var e: HSprite; var sy: Float; }>);
        var n: Int = 3;
        {    var assetsGameElements6: SpriteLib = Assets.gameElements;
            var rpParent3: h2d.Object = null;
            var picker:Int->Int = null;
            var rpFrame3: Int = 0;
            if (rpFrame3 < 0 || !assetsGameElements6.groups.exists("wallEggGib") || (assetsGameElements6.groups.get("wallEggGib") : LibGroup).frames.length <= rpFrame3) {
                throw "Unknown group " + "wallEggGib";
            }
            var picker6: ((Int) -> Int) = (picker == null ? Std.random : picker);
            var n9: Null<Int> = picker6((assetsGameElements6.groups.get("wallEggGib") : LibGroup).frames.length);
            var rpSmooth3: Null<Bool> = null;
            if (n9 == null) {
                n9 = 0;
            }
            var e = new HSprite(assetsGameElements6, "wallEggGib", n9);
            if (rpParent3 != null) {
                rpParent3.addChild(e);
            }
            var ePivot13: SpritePivot = e.pivot;
            ePivot13.centerFactorX = 0.0;
            ePivot13.centerFactorY = 0.0;
            ePivot13.usingFactor = true;
            ePivot13.isUndefined = false;
            if (rpSmooth3 != null) {
                e.smooth = rpSmooth3;
            }
            e.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(e, "MainFrontWalls");
            var ePivot14: SpritePivot = e.pivot;
            ePivot14.centerFactorX = 0.5;
            ePivot14.centerFactorY = 0.1;
            ePivot14.usingFactor = true;
            ePivot14.isUndefined = false;
            var x5: Float = (this.cx + this.xr) * 24.0 - 6.0 + Math.random() * 2.0 * (Std.random(2) * 2 - 1) + 0.0 / (n - 1);
            e.posChanged = true;
            @:bypassAccessor e.x = x5;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value12: Float = Math.random() * 6.0;
            e.posChanged = true;
            @:bypassAccessor e.y = centerY + value12;
            var scaleX4: Float = (0.8 + Math.random()) * (Std.random(2) * 2 - 1);
            e.posChanged = true;
            @:bypassAccessor e.scaleX = scaleX4;
            e.set_visible(false);
            var eColor3: h3d.Vector = e.color;
            var value13: Null<Float> = 1.0;
            if (value13 == null) {
                value13 = 1.0;
            }
            var color = Std.int(cast(value13, Float) * 255.0) << 24 | c;
            @:bypassAccessor eColor3.x = (color >> 16 & 255) / 255.0;
            @:bypassAccessor eColor3.y = (color >> 8 & 255) / 255.0;
            eColor3.z = (color & 255) / 255.0;
            eColor3.w = (color >>> 24) / 255.0;
            this._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
            this.gibs.push({ sy: 0.8 + Math.random() * 0.8, e: e });}
        {    var assetsGameElements7: SpriteLib = Assets.gameElements;
            var rpParent2: h2d.Object = null;
            var picker:Int->Int = null;
            var rpFrame2: Int = 0;
            if (rpFrame2 < 0 || !assetsGameElements7.groups.exists("wallEggGib") || (assetsGameElements7.groups.get("wallEggGib") : LibGroup).frames.length <= rpFrame2) {
                throw "Unknown group " + "wallEggGib";
            }
            var picker7: ((Int) -> Int) = (picker == null ? Std.random : picker);
            var n10: Null<Int> = picker7((assetsGameElements7.groups.get("wallEggGib") : LibGroup).frames.length);
            var rpSmooth2: Null<Bool> = null;
            if (n10 == null) {
                n10 = 0;
            }
            var e1 = new HSprite(assetsGameElements7, "wallEggGib", n10);
            if (rpParent2 != null) {
                rpParent2.addChild(e1);
            }
            var e1Pivot3: SpritePivot = e1.pivot;
            e1Pivot3.centerFactorX = 0.0;
            e1Pivot3.centerFactorY = 0.0;
            e1Pivot3.usingFactor = true;
            e1Pivot3.isUndefined = false;
            if (rpSmooth2 != null) {
                e1.smooth = rpSmooth2;
            }
            e1.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(e1, "MainFrontWalls");
            var e1Pivot4: SpritePivot = e1.pivot;
            e1Pivot4.centerFactorX = 0.5;
            e1Pivot4.centerFactorY = 0.1;
            e1Pivot4.usingFactor = true;
            e1Pivot4.isUndefined = false;
            var x6: Float = (this.cx + this.xr) * 24.0 - 6.0 + Math.random() * 2.0 * (Std.random(2) * 2 - 1) + 12.0 / (n - 1);
            e1.posChanged = true;
            @:bypassAccessor e1.x = x6;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value15: Float = Math.random() * 6.0;
            e1.posChanged = true;
            @:bypassAccessor e1.y = centerY + value15;
            var scaleX5: Float = (0.8 + Math.random()) * (Std.random(2) * 2 - 1);
            e1.posChanged = true;
            @:bypassAccessor e1.scaleX = scaleX5;
            e1.set_visible(false);
            var e1Color2: h3d.Vector = e1.color;
            var value16: Null<Float> = 1.0;
            if (value16 == null) {
                value16 = 1.0;
            }
            var color = Std.int(cast(value16, Float) * 255.0) << 24 | c;
            @:bypassAccessor e1Color2.x = (color >> 16 & 255) / 255.0;
            @:bypassAccessor e1Color2.y = (color >> 8 & 255) / 255.0;
            e1Color2.z = (color & 255) / 255.0;
            e1Color2.w = (color >>> 24) / 255.0;
            this._level.scroller.addChildAt(e1, Const.DP_FOREGROUND);
            this.gibs.push({ sy: 0.8 + Math.random() * 0.8, e: e1 });}
        {    var assetsGameElements8: SpriteLib = Assets.gameElements;
            var rpParent: h2d.Object = null;
            var picker:Int->Int = null;
            var rpFrame: Int = 0;
            if (rpFrame < 0 || !assetsGameElements8.groups.exists("wallEggGib") || (assetsGameElements8.groups.get("wallEggGib") : LibGroup).frames.length <= rpFrame) {
                throw "Unknown group " + "wallEggGib";
            }
            var picker8: ((Int) -> Int) = (picker == null ? Std.random : picker);
            var n11: Null<Int> = picker8((assetsGameElements8.groups.get("wallEggGib") : LibGroup).frames.length);
            var rpSmooth: Null<Bool> = null;
            if (n11 == null) {
                n11 = 0;
            }
            var e11 = new HSprite(assetsGameElements8, "wallEggGib", n11);
            if (rpParent != null) {
                rpParent.addChild(e11);
            }
            var e11Pivot3: SpritePivot = e11.pivot;
            e11Pivot3.centerFactorX = 0.0;
            e11Pivot3.centerFactorY = 0.0;
            e11Pivot3.usingFactor = true;
            e11Pivot3.isUndefined = false;
            if (rpSmooth != null) {
                e11.smooth = rpSmooth;
            }
            e11.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(e11, "MainFrontWalls");
            var e11Pivot4: SpritePivot = e11.pivot;
            e11Pivot4.centerFactorX = 0.5;
            e11Pivot4.centerFactorY = 0.1;
            e11Pivot4.usingFactor = true;
            e11Pivot4.isUndefined = false;
            var x7: Float = (this.cx + this.xr) * 24.0 - 6.0 + Math.random() * 2.0 * (Std.random(2) * 2 - 1) + 24.0 / (n - 1);
            e11.posChanged = true;
            @:bypassAccessor e11.x = x7;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value18: Float = Math.random() * 6.0;
            e11.posChanged = true;
            @:bypassAccessor e11.y = centerY + value18;
            var scaleX6: Float = (0.8 + Math.random()) * (Std.random(2) * 2 - 1);
            e11.posChanged = true;
            @:bypassAccessor e11.scaleX = scaleX6;
            e11.set_visible(false);
            var e11Color2: h3d.Vector = e11.color;
            var value19: Null<Float> = 1.0;
            if (value19 == null) {
                value19 = 1.0;
            }
            var n12: Int = Std.int(cast(value19, Float) * 255.0) << 24 | c;
            @:bypassAccessor e11Color2.x = (n12 >> 16 & 255) / 255.0;
            @:bypassAccessor e11Color2.y = (n12 >> 8 & 255) / 255.0;
            e11Color2.z = (n12 & 255) / 255.0;
            e11Color2.w = (n12 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e11, Const.DP_FOREGROUND);
            this.gibs.push({ sy: 0.8 + Math.random() * 0.8, e: e11 });}
    }

    public override function setDepth(layer: Int): Void {
        var e: HSprite = null;
        for (e2 in this.links) {
            e = e2;
            this._level.scroller.addChildAt(e, layer);
        }
        for (e in this.gibs) {
            this._level.scroller.addChildAt(e.e, layer);
        }
        this._level.scroller.addChildAt(this.core2, layer);
        super.setDepth(layer);
        for (e in this.veins) {
            this._level.scroller.addChildAt(e, layer);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var core: HSprite = this.core2;
        if (core != null && core.parent != null) {
            core.parent.removeChild(core);
        }
        var e: HSprite = null;
        for (e2 in this.veins) {
            e = e2;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        for (e in this.links) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        for (e in this.gibs) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.veins = null;
        this.links = null;
        this.gibs = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.mobData != null) {
            var spd: Float = (this.cd.has("delayedHatch") ? 3.0 : 0.5);
            var spr2: HSprite = this.spr;
            var scaleX: Float = spr2.scaleX + 0.05 * Math.cos(this.__uid + pr.Game.ME.ftime * 0.17 * spd);
            spr2.scaleX = scaleX;
            var spr3: HSprite = this.spr;
            var scaleY: Float = spr3.scaleY + 0.05 * Math.sin(this.__uid + pr.Game.ME.ftime * 0.12 * spd);
            spr3.scaleY = scaleY;
            var core22: HSprite = this.core2;
            var scaleX2: Float = 1.0 + 0.05 * Math.cos(this.__uid + pr.Game.ME.ftime * 0.11 * spd);
            core22.scaleX = scaleX2;
            var core23: HSprite = this.core2;
            var scaleY2: Float = 1.0 + 0.05 * Math.sin(this.__uid + pr.Game.ME.ftime * 0.09 * spd);
            core23.scaleY = scaleY2;
            var spr4: HSprite = this.spr;
            var x2: Float = spr4.x;
            var rand: Float = (this.cd.has("delayedHatch") && this.cd._getRatio(this.cd.key("delayedHatch")) <= 0.5 ? Math.random() * (Std.random(2) * 2 - 1) : 0.0);
            spr4.x = x2 + rand;
            var spr5: HSprite = this.spr;
            var y2: Float = spr5.y;
            var rand2: Float = (this.cd.has("delayedHatch") && this.cd._getRatio(this.cd.key("delayedHatch")) <= 0.5 ? Math.random() * (Std.random(2) * 2 - 1) : 0.0);
            spr5.y = y2 + rand2;
        }
        var spr6: HSprite = this.spr;
        spr6.y -= this.hei * 0.5;
        var core24: HSprite = this.core2;
        core24.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        core24.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var e: HSprite;
        for (e2 in this.veins) {
            e = e2;
            if (this.mobData == null) {
                e.set_visible(false);
            } else {
                var rotation: Float;
                rotation = e.rotation + Math.random() * 0.02 * (Std.random(2) * 2 - 1);
                e.rotation = rotation;
            }
        }
        var i: Int = 0;
        for (e in this.links) {
            var uid: Float;
            uid = this.__uid;
            var me: pr.Game;
            me = pr.Game.ME;
            var cosVal: Float;
            cosVal = Math.cos(uid + me.ftime * 0.1 + i * 2);
            e.scaleY = 1.0 + 0.1 * cosVal;
            i++;
        }
        i = 0;
        for (e in this.gibs) {
            var eE: HSprite;
            eE = e.e;
            var eSy: Float;
            eSy = e.sy;
            var uid2: Float;
            uid2 = this.__uid;
            var me2: pr.Game;
            me2 = pr.Game.ME;
            var cosVal: Float;
            cosVal = Math.cos(uid2 + me2.ftime * 0.03 + i * 2);
            eE.scaleY = eSy + 0.1 * cosVal;
            e.e.set_visible(this.mobData == null);
            i++;
        }
        var rate1: tool.Cooldown = this.cd;
        if (this.mobData == null && !this.cd.hasSetF("gibDrop", (0.3 + Math.random() * 2.7) * rate1.baseFps, false)) {
            this._level.fx.gibDrop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        }
        var rate2: tool.Cooldown = this.cd;
        if (this.mobData != null && !this.cd.hasSetF("gibDrop", (2.0 + Math.random() * 3.0) * rate2.baseFps, false)) {
            this._level.fx.gibDrop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
        }
    }

    public function hatch(): Void {
        if (this.mobData == null) {
            return;
        }
        for (e in (cast this._level.entitiesByClass.get(35915) : Array<en.inter.WallEgg>)) {
            var value: Float;
            var flag: Bool;
            if (e != this && e.mobData == null && !e.cd.has("delayedHatch")) {
                var value2: Float = (e == null ? 99999.0 : Math.sqrt((e == null ? 99999.0 : {
                    var ratio: Float = 0.020833333333333332;
                    var dx: Float = (this.cx + this.xr) - (e.cx + e.xr);
                    var centerY: Float = (this.cy + this.yr) - ratio * this.hei - ((e.cy + e.yr) - ratio * e.hei);
                    dx * dx + centerY * centerY;
                })));
                flag = value2 <= 8.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var hasColl: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = this;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap;
                    levelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = e.cx;
                    var cy2: Int;
                    cy2 = e.cy;
                    hasColl = levelMap.hasColl(cx2, cy2);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx: Int;
                    cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int;
                    centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var eCx: Int;
                    eCx = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int;
                    eCenterCy = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n5: Int;
                        n5 = cx;
                        var n6: Int;
                        n6 = centerCy;
                        var n7: Int;
                        n7 = eCx;
                        var n8: Int;
                        n8 = eCenterCy;
                        var levelMap2: LevelMap;
                        levelMap2 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap3: LevelMap;
                        var flag3: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                            if (rtFlag) {
                                levelMap3 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                    if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(cx, centerCy + 1)) {
                                            var rtIndex = centerCy - 1;
                                            flag3 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag3 = true;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = true;
                        }
                        var flag4: Bool;
                        if (!flag3) {
                            var levelMap4: LevelMap;
                            levelMap4 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit, Int);
                            var cellIdx: Int;
                            cellIdx = cx + centerCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag4 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var levelMap5: LevelMap;
                            levelMap5 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var levelMap6: LevelMap;
                            var flag6: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (rtFlag) {
                                    levelMap6 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var rtIndex = eCenterCy - 1;
                                                flag6 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag6 = true;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = true;
                            }
                            var flag7: Bool;
                            if (!flag6) {
                                var levelMap7: LevelMap;
                                levelMap7 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var rtLimit3: Int;
                                rtLimit3 = cast(rtLimit, Int);
                                var cellIdx: Int;
                                cellIdx = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            flag5 = !flag7;
                        } else {
                            flag5 = true;
                        }
                        if (flag5) {
                            flag2 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - centerCy;
                            var diff2: Int;
                            diff2 = eCx - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag8: Bool;
                            flag8 = absDiff > absDiff2;
                            if (flag8) {
                                n5 = centerCy;
                                n6 = cx;
                                n7 = eCenterCy;
                                n8 = eCx;
                            }
                            if (n7 < n5) {
                                var n15: Int;
                                n15 = n5;
                                n5 = n7;
                                n7 = n15;
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                            }
                            var diff3: Int;
                            diff3 = n7 - n5;
                            var diff4: Int;
                            diff4 = n8 - n6;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n21: Int;
                            n21 = Math.floor(diff3 / 2.0);
                            var n22: Int;
                            n22 = n6;
                            var n23: Int;
                            n23 = (n6 < n8 ? 1 : -1);
                            var flag9: Bool;
                            flag9 = true;
                            if (flag8) {
                                for (i2 in n5...n7 + 1) {
                                    var levelMap8: LevelMap;
                                    levelMap8 = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap9: LevelMap;
                                    var flag10: Bool;
                                    if (!(n22 >= 0 && n22 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei ? levelMap8.collisions[n22 + i2 * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i2 * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            levelMap9 = (rtOwner._level == null ? null : rtOwner._level.map);
                                            if (n22 >= 0 && n22 < levelMap9.wid && i2 >= 0 && i2 < levelMap9.hei) {
                                                if (levelMap9.collisions[n22 + i2 * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i2 + 1)) {
                                                        var rtIndex = i2 - 1;
                                                        flag10 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag10 = true;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                    var flag11: Bool;
                                    if (!flag10) {
                                        var levelMap10: LevelMap;
                                        levelMap10 = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var cellIdx: Int;
                                        cellIdx = n22 + i2 * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    if (!flag11) {
                                        flag9 = false;
                                        break;
                                    }
                                    n21 -= absDiff4;
                                    if (n21 < 0) {
                                        n22 += n23;
                                        n21 += diff3;
                                    }
                                }
                            } else {
                                for (i3 in n5...n7 + 1) {
                                    var levelMap11: LevelMap;
                                    levelMap11 = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap12: LevelMap;
                                    var flag12: Bool;
                                    if (!(i3 >= 0 && i3 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i3 >= 0 && i3 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i3 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i3 + n22 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            levelMap12 = (rtOwner._level == null ? null : rtOwner._level.map);
                                            if (i3 >= 0 && i3 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                if (levelMap12.collisions[i3 + n22 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i3, n22 + 1)) {
                                                        var rtIndex = n22 - 1;
                                                        flag12 = i3 >= 0 && i3 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i3 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag12 = true;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    var flag13: Bool;
                                    if (!flag12) {
                                        var levelMap13: LevelMap;
                                        levelMap13 = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var cellIdx: Int;
                                        cellIdx = i3 + n22 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    if (!flag13) {
                                        flag9 = false;
                                        break;
                                    }
                                    n21 -= absDiff4;
                                    if (n21 < 0) {
                                        n22 += n23;
                                        n21 += diff3;
                                    }
                                }
                            }
                            flag2 = flag9;
                        }
                    } else {
                        var n26: Int;
                        n26 = cx;
                        var n27: Int;
                        n27 = centerCy;
                        var n28: Int;
                        n28 = eCx;
                        var n29: Int;
                        n29 = eCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                        isPositionEmptyWithoutOneWay = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag2 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - centerCy;
                            var diff2: Int;
                            diff2 = eCx - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag14: Bool;
                            flag14 = absDiff > absDiff2;
                            if (flag14) {
                                n26 = centerCy;
                                n27 = cx;
                                n28 = eCenterCy;
                                n29 = eCx;
                            }
                            if (n28 < n26) {
                                var n34: Int;
                                n34 = n26;
                                n26 = n28;
                                n28 = n34;
                                var n35: Int;
                                n35 = n27;
                                n27 = n29;
                                n29 = n35;
                            }
                            var diff3: Int;
                            diff3 = n28 - n26;
                            var diff4: Int;
                            diff4 = n29 - n27;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n40: Int;
                            n40 = Math.floor(diff3 / 2.0);
                            var n41: Int;
                            n41 = n27;
                            var n42: Int;
                            n42 = (n27 < n29 ? 1 : -1);
                            var flag15: Bool;
                            flag15 = true;
                            if (flag14) {
                                for (i4 in n26...n28 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n41, i4)) {
                                        flag15 = false;
                                        break;
                                    }
                                    n40 -= absDiff4;
                                    if (n40 < 0) {
                                        n41 += n42;
                                        n40 += diff3;
                                    }
                                }
                            } else {
                                for (i5 in n26...n28 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i5, n41)) {
                                        flag15 = false;
                                        break;
                                    }
                                    n40 -= absDiff4;
                                    if (n40 < 0) {
                                        n41 += n42;
                                        n40 += diff3;
                                    }
                                }
                            }
                            flag2 = flag15;
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                var cdRecv = e.cd; var cdFps = e.cd;
                cdRecv.setF("delayedHatch", en.inter.WallEgg.HATCH_DURATION * 2.0 * (0.8 + Math.random() * 0.3999999999999999) * cdFps.baseFps, false);
            }
        }
        this.setDepth(Const.DP_ROOM_BACK);
        this._level.fx.gibExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var rtPaired28934Obj = this._level.lAudio;
        rtPaired28934Obj.playEventAt(hxd.Res.sfx.enm.egg_break, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var e: en.Mob = this._level.attachMob(this.mobData);
        e.setPosCase(this.cx, this.cy, null, null);
        e.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        e.dy = -0.1 + Math.random() * 0.4;
        e.setNemesisTarget(this._level.game.hero);
        e.lockAiS(0.1 + Math.random() * 0.19999999999999998);
        e.setAffectS(63, 99999.0);
        for (i in 0...this.mobData.carriedInfection) {
            e.setAffectS(115, 99999.0, cast 0, null);
        }
        {
            var spr: HSprite = this.spr;
            var rtLib:SpriteLib = null;
            var rtRandom = Std.random;
            var lib2: SpriteLib = spr.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib2.groups.exists("wallEggOpen") || (lib2.groups.get("wallEggOpen") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "wallEggOpen";
            }
            spr.set(rtLib, "wallEggOpen", ((rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("wallEggOpen") : LibGroup).frames.length)));
        }
        {
            var core: HSprite = this.core2;
            var rtLib:SpriteLib = null;
            var rtRandom = Std.random;
            var lib5: SpriteLib = core.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib5.groups.exists("wallEggOpen") || (lib5.groups.get("wallEggOpen") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "wallEggOpen";
            }
            core.set(rtLib, "wallEggOpen", ((rtRandom == null ? Std.random : rtRandom)((lib5.groups.get("wallEggOpen") : LibGroup).frames.length)));
        }
        this.mobData = null;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "delayedHatch") {
            this.hatch();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.mobData != null && this.isOnScreen && !this.cd.has("delayedHatch")) {
            for (e in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var value3: Float;
                        value3 = cx2 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var value4: Float;
                        value4 = value3 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var value5: Float;
                        value5 = cy3 + this.yr;
                        var hei: Float;
                        hei = this.hei;
                        var value6: Float;
                        value6 = value5 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var value7: Float;
                        value7 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var value8: Float;
                        value8 = value6 - (value7 - 0.020833333333333332 * e.hei);
                        distSq = value4 * value4 + value8 * value8;
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr0Var397_2: Bool;
                if (dist <= 10.0) {
                    var flag: Bool;
                    var tr0Var165: LevelMap;
                    var tr0Var27: LevelMap;
                    var tr0Var251: LevelMap;
                    var tr0Var267: LevelMap;
                    var tr0Var40: LevelMap;
                    var tr0Var358: LevelMap;
                    var tr0Var390: Int;
                    var tr0Var651: Int;
                    var tr0RtFlag0:Bool = false;
                    var tr0RtLimit0:Null<Int> = null;
                    var tr0RtOwner0:Entity = this;
                    var tr0Var24: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0Var22: LevelMap = (this._level == null ? null : this._level.map);
                        var tr0HCx: Int = e.cx;
                        var tr0HCy: Int = e.cy;
                        tr0Var24 = tr0Var22.hasColl(tr0HCx, tr0HCy);
                    } else {
                        tr0Var24 = false;
                    }
                    if (tr0Var24) {
                        tr0Var397_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0RtLimit0 != null) {
                            var tr0Var163: Int = tr0Var132;
                            var tr0Var34: Int = tr0Var140;
                            var tr0Var35: Int = tr0Var149;
                            var tr0Var36: Int = tr0Var162;
                            if ((this : Entity)._level == null) {
                                tr0Var165 = null;
                            } else {
                                tr0Var165 = (this : Entity)._level.map;
                            }
                            var tr0Var42: Bool;
                            if (!(tr0Var132 >= 0 && tr0Var132 < tr0Var165.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var165.hei) || tr0Var165.hasColl(tr0Var132, tr0Var140) && tr0Var165.collisions[tr0Var132 + tr0Var140 * tr0Var165.wid] & 4 == 0) {
                                if (tr0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var27 = null;
                                    } else {
                                        tr0Var27 = (this : Entity)._level.map;
                                    }
                                    if (tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var27.hei) {
                                        if (tr0Var27.collisions[tr0Var132 + tr0Var140 * tr0Var27.wid] & 8 != 0) {
                                            if (tr0Var27.hasColl(tr0Var132, tr0Var140 + 1)) {
                                                var tr0RtIndex = tr0Var140 - 1;
                                                tr0Var42 = tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var27.hei && tr0Var27.collisions[tr0Var132 + (tr0RtIndex) * tr0Var27.wid] & 512 != 0;
                                            } else {
                                                tr0Var42 = true;
                                            }
                                        } else {
                                            tr0Var42 = false;
                                        }
                                    } else {
                                        tr0Var42 = false;
                                    }
                                } else {
                                    tr0Var42 = false;
                                }
                            } else {
                                tr0Var42 = true;
                            }
                            var tr0Var45: Bool;
                            if (!tr0Var42) {
                                if ((this : Entity)._level == null) {
                                    tr0Var251 = null;
                                } else {
                                    tr0Var251 = (this : Entity)._level.map;
                                }
                                var tr0Var253: Int = cast(tr0RtLimit0, Int);
                                var tr0Var256: Int = tr0Var132 + tr0Var140 * tr0Var251.wid;
                                if (tr0Var256 >= tr0Var251.fastSpots.length) {
                                    tr0Var45 = false;
                                } else {
                                    var tr0Var46: SpotFlags = tr0Var251.fastSpots[tr0Var256];
                                    if (tr0Var46 != null && (tr0Var253 > 31 ? tr0Var46.high : tr0Var46.low) & 1 << tr0Var253 != 0) { tr0Var45 = true; } else { tr0Var45 = false; }
                                }
                            } else {
                                tr0Var45 = true;
                            }
                            var tr0Var377: Bool;
                            if (tr0Var45) {
                                if ((this : Entity)._level == null) {
                                    tr0Var267 = null;
                                } else {
                                    tr0Var267 = (this : Entity)._level.map;
                                }
                                var tr0Var49: Bool;
                                if (!(tr0Var149 >= 0 && tr0Var149 < tr0Var267.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var267.hei) || tr0Var267.hasColl(tr0Var149, tr0Var162) && tr0Var267.collisions[tr0Var149 + tr0Var162 * tr0Var267.wid] & 4 == 0) {
                                    if (tr0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0Var40 = null;
                                        } else {
                                            tr0Var40 = (this : Entity)._level.map;
                                        }
                                        if (tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var40.hei) {
                                            if (tr0Var40.collisions[tr0Var149 + tr0Var162 * tr0Var40.wid] & 8 != 0) {
                                                if (tr0Var40.hasColl(tr0Var149, tr0Var162 + 1)) {
                                                    var tr0RtIndex = tr0Var162 - 1;
                                                    tr0Var49 = tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var40.hei && tr0Var40.collisions[tr0Var149 + (tr0RtIndex) * tr0Var40.wid] & 512 != 0;
                                                } else {
                                                    tr0Var49 = true;
                                                }
                                            } else {
                                                tr0Var49 = false;
                                            }
                                        } else {
                                            tr0Var49 = false;
                                        }
                                    } else {
                                        tr0Var49 = false;
                                    }
                                } else {
                                    tr0Var49 = true;
                                }
                                var tr0Var50: Bool;
                                if (!tr0Var49) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var358 = null;
                                    } else {
                                        tr0Var358 = (this : Entity)._level.map;
                                    }
                                    var tr0Var360: Int = cast(tr0RtLimit0, Int);
                                    var tr0Var363: Int = tr0Var149 + tr0Var162 * tr0Var358.wid;
                                    if (tr0Var363 >= tr0Var358.fastSpots.length) {
                                        tr0Var50 = false;
                                    } else {
                                        var tr0Var368: SpotFlags = tr0Var358.fastSpots[tr0Var363];
                                        if (tr0Var368 != null && (tr0Var360 > 31 ? tr0Var368.high : tr0Var368.low) & 1 << tr0Var360 != 0) { tr0Var50 = true; } else { tr0Var50 = false; }
                                    }
                                } else {
                                    tr0Var50 = true;
                                }
                                tr0Var377 = !tr0Var50;
                            } else {
                                tr0Var377 = true;
                            }
                            if (tr0Var377) {
                                tr0Var397_2 = false;
                            } else {
                                var tr0Var380: Int = tr0Var162 - tr0Var140;
                                var tr0Var381: Int = tr0Var149 - tr0Var132;
                                var tr0Var383: Int = (tr0Var380 < 0 ? -tr0Var380 : tr0Var380);
                                var tr0Var385: Int = (tr0Var381 < 0 ? -tr0Var381 : tr0Var381);
                                var tr0Var386: Bool = tr0Var383 > tr0Var385;
                                if (tr0Var386) {
                                    tr0Var163 = tr0Var140;
                                    tr0Var34 = tr0Var132;
                                    tr0Var35 = tr0Var162;
                                    tr0Var36 = tr0Var149;
                                }
                                if (tr0Var35 < tr0Var163) {
                                    var tr0Var387: Int = tr0Var163;
                                    tr0Var163 = tr0Var35;
                                    tr0Var35 = tr0Var387;
                                    var tr0Var388: Int = tr0Var34;
                                    tr0Var34 = tr0Var36;
                                    tr0Var36 = tr0Var388;
                                }
                                var tr0Var389: Int = tr0Var35 - tr0Var163;
                                var tr0Var390: Int = tr0Var36 - tr0Var34;
                                var tr0Var392T: Int = (tr0Var390 < 0 ? -tr0Var390 : tr0Var390);
                                var tr0Var392: Int = Math.floor(tr0Var392T);
                                var tr0Var396: Int = Math.floor(tr0Var389 / 2.0);
                                var tr0Var54: Int = tr0Var34;
                                var tr0Var55: Int = (tr0Var34 < tr0Var36 ? 1 : -1);
                                var tr0Var397: Bool = true;
                                if (tr0Var386) {
                                    for (tr0Var398 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var400: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var63: Bool;
                                        if (!(tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei) || (tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei ? tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 1 != 0 : true) && tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var433: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var433.hei) {
                                                    if (tr0Var433.collisions[tr0Var54 + tr0Var398 * tr0Var433.wid] & 8 != 0) {
                                                        if (tr0Var433.hasColl(tr0Var54, tr0Var398 + 1)) {
                                                            var tr0RtIndex = tr0Var398 - 1;
                                                            tr0Var63 = tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var433.hei && tr0Var433.collisions[tr0Var54 + (tr0RtIndex) * tr0Var433.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var63 = true;
                                                        }
                                                    } else {
                                                        tr0Var63 = false;
                                                    }
                                                } else {
                                                    tr0Var63 = false;
                                                }
                                            } else {
                                                tr0Var63 = false;
                                            }
                                        } else {
                                            tr0Var63 = true;
                                        }
                                        var tr0Var65: Bool;
                                        if (!tr0Var63) {
                                            var tr0Var487: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var489: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var492: Int = tr0Var54 + tr0Var398 * tr0Var487.wid;
                                            if (tr0Var492 >= tr0Var487.fastSpots.length) {
                                                tr0Var65 = false;
                                            } else {
                                                var tr0Var497: SpotFlags = tr0Var487.fastSpots[tr0Var492];
                                                if (tr0Var497 != null && (tr0Var489 > 31 ? tr0Var497.high : tr0Var497.low) & 1 << tr0Var489 != 0) { tr0Var65 = true; } else { tr0Var65 = false; }
                                            }
                                        } else {
                                            tr0Var65 = true;
                                        }
                                        if (!tr0Var65) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                } else {
                                    for (tr0Var514 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var516: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var607: Bool;
                                        if (!(tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei) || (tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei ? tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 1 != 0 : true) && tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var552: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var552.hei) {
                                                    if (tr0Var552.collisions[tr0Var514 + tr0Var54 * tr0Var552.wid] & 8 != 0) {
                                                        if (tr0Var552.hasColl(tr0Var514, tr0Var54 + 1)) {
                                                            var tr0RtIndex = tr0Var54 - 1;
                                                            tr0Var607 = tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var552.hei && tr0Var552.collisions[tr0Var514 + (tr0RtIndex) * tr0Var552.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var607 = true;
                                                        }
                                                    } else {
                                                        tr0Var607 = false;
                                                    }
                                                } else {
                                                    tr0Var607 = false;
                                                }
                                            } else {
                                                tr0Var607 = false;
                                            }
                                        } else {
                                            tr0Var607 = true;
                                        }
                                        var tr0Var617: Bool;
                                        if (!tr0Var607) {
                                            var tr0Var609: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var611: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var614: Int = tr0Var514 + tr0Var54 * tr0Var609.wid;
                                            if (tr0Var614 >= tr0Var609.fastSpots.length) {
                                                tr0Var617 = false;
                                            } else {
                                                var tr0Var620: SpotFlags = tr0Var609.fastSpots[tr0Var614];
                                                if (tr0Var620 != null && (tr0Var611 > 31 ? tr0Var620.high : tr0Var620.low) & 1 << tr0Var611 != 0) { tr0Var617 = true; } else { tr0Var617 = false; }
                                            }
                                        } else {
                                            tr0Var617 = true;
                                        }
                                        if (!tr0Var617) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                }
                                tr0Var397_2 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                tr0Var397_2 = false;
                            } else {
                                var tr0Var641: Int = tr0Var162 - tr0Var140;
                                var tr0Var642: Int = tr0Var149 - tr0Var132;
                                var tr0Var644: Int = (tr0Var641 < 0 ? -tr0Var641 : tr0Var641);
                                var tr0Var646: Int = (tr0Var642 < 0 ? -tr0Var642 : tr0Var642);
                                var tr0Var647: Bool = tr0Var644 > tr0Var646;
                                if (tr0Var647) {
                                    tr0Var634 = tr0Var140;
                                    tr0Var635 = tr0Var132;
                                    tr0Var636 = tr0Var162;
                                    tr0Var637 = tr0Var149;
                                }
                                if (tr0Var636 < tr0Var634) {
                                    var tr0Var648: Int = tr0Var634;
                                    tr0Var634 = tr0Var636;
                                    tr0Var636 = tr0Var648;
                                    var tr0Var649: Int = tr0Var635;
                                    tr0Var635 = tr0Var637;
                                    tr0Var637 = tr0Var649;
                                }
                                var tr0Var650: Int = tr0Var636 - tr0Var634;
                                var tr0Var651: Int = tr0Var637 - tr0Var635;
                                var tr0Var655T: Int = (tr0Var651 < 0 ? -tr0Var651 : tr0Var651);
                                var tr0Var655: Int = Math.floor(tr0Var655T);
                                var tr0Var659: Int = Math.floor(tr0Var650 / 2.0);
                                var tr0Var660: Int = tr0Var635;
                                var tr0Var661: Int = (tr0Var635 < tr0Var637 ? 1 : -1);
                                var tr0Var662: Bool = true;
                                if (tr0Var647) {
                                    for (tr0Var666 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var660, tr0Var666)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                } else {
                                    for (tr0Var676 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var676, tr0Var660)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                }
                                tr0Var397_2 = tr0Var662;
                            }
                        }
                    }
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var rand: Float;
                    rand = en.inter.WallEgg.HATCH_DURATION * (0.6 + Math.random() * 0.9);
                    var baseFps: Float;
                    baseFps = cd2.baseFps;
                    cd3.setF("delayedHatch", rand * cd2.baseFps, false);
                    break;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.WallEgg.__eclids;
    }
}
