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
            if (!((this.getLevelMap()).hasColl(element1.x, element1.y))) {
                var hasColl2: Bool = (this.getLevelMap()).hasColl((element1.x - 1), element1.y)
                    || (this.getLevelMap()).hasColl((element1.x + 1), element1.y);
                var hasColl3: Bool = hasColl2
                    || (this.getLevelMap()).hasColl(element1.x, (element1.y - 1));
                hasColl = hasColl3 || (this.getLevelMap()).hasColl(element1.x, (element1.y + 1));
            } else {
                hasColl = false;
            }
            return hasColl;
        });
        for (e in this._level.getEntities(en.inter.WallEgg)) {
            if (e != this) {
                dh.remove(function(element2) return element2.x == e.cx && element2.y == e.cy);
            }
        }
        dh.remove(function(element3) {
            var y5: Int = element3.y;
            return (this.getLevelMap()).getGroundY(element3.x, y5) - y5 > 7;
        });
        dh.score(function(element4) {
            var levelMap: LevelMap = this.getLevelMap();
            var x5: Int = element4.x;
            var y6: Int = element4.y;
            var cellToRoom: Int;
            if (this._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                cellToRoom = ((cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1));
            }
            return ((x5 >= 0 && x5 < levelMap.wid && y6 >= 0 && y6 < levelMap.hei ? levelMap.cellToRoom[x5 + y6 * levelMap.wid] : -1)) != cellToRoom ? -10.0 : 0.0;
        });
        dh.score(function(element5) return this.sightCheckCase(element5.x, element5.y, (null : Null<Int>)) ? 10.0 : 0.0);
        dh.score(function(element6) {
            return (this.getLevelMap()).hasColl(element6.x, (element6.y + 1)) ? 2.0 : 0.0;
        });
        dh.score(function(element7) {
            var result: Float;
            if ((this.getLevelMap()).hasColl((element7.x - 1), element7.y)) {
                var levelMap3: LevelMap = this.getLevelMap();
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
            if ((this.getLevelMap()).hasColl((element8.x + 1), element8.y)) {
                var levelMap4: LevelMap = this.getLevelMap();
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
            if ((this.getLevelMap()).hasColl(element9.x, (element9.y - 1))) {
                var levelMap5: LevelMap = this.getLevelMap();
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
            var hSprite: HSprite = assetsGameElements2.h_get(str, (picker == null ? Std.random : picker)(currentGroup.frames.length), rpParent8);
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
            this.core2.colorize(c);}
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
                    e = assetsGameElements.h_get("eggLink", picker2((assetsGameElements.groups.get("eggLink"):LibGroup).frames.length), rpParent7);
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
                        e.rawTile.setPosition(eFrameData.x,eFrameData.y);e.rawTile.setSize(eFrameData.wid,eFrameData.hei);var width: Int = eFrameData.realX;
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
            var e = assetsGameElements3.h_get("wallEggVein", picker3((assetsGameElements3.groups.get("wallEggVein") : LibGroup).frames.length), rpParent6);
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
            var e1: HSprite = assetsGameElements4.h_get("wallEggVein", picker4((assetsGameElements4.groups.get("wallEggVein") : LibGroup).frames.length), rpParent5);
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
            var e11: HSprite = assetsGameElements5.h_get("wallEggVein", picker5((assetsGameElements5.groups.get("wallEggVein") : LibGroup).frames.length), rpParent4);
            this.veins.push(e11);
            var e11Pivot2: SpritePivot = e11.pivot;
            e11Pivot2.centerFactorX = 0.5;
            e11Pivot2.centerFactorY = 0.5;
            e11Pivot2.usingFactor = true;
            e11Pivot2.isUndefined = false;
            e11.colorize(14100572);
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
            var e = assetsGameElements6.h_get("wallEggGib", picker6((assetsGameElements6.groups.get("wallEggGib") : LibGroup).frames.length), rpParent3);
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
            var e1 = assetsGameElements7.h_get("wallEggGib", picker7((assetsGameElements7.groups.get("wallEggGib") : LibGroup).frames.length), rpParent2);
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
            var e11 = assetsGameElements8.h_get("wallEggGib", picker8((assetsGameElements8.groups.get("wallEggGib") : LibGroup).frames.length), rpParent);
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
            e11.colorize(c);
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
            var eE: HSprite = e.e;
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
            var rand: Float = (this.cd.has("delayedHatch") && this.cd.getRatio("delayedHatch") <= 0.5 ? Math.random() * (Std.random(2) * 2 - 1) : 0.0);
            spr4.x = x2 + rand;
            var spr5: HSprite = this.spr;
            var y2: Float = spr5.y;
            var rand2: Float = (this.cd.has("delayedHatch") && this.cd.getRatio("delayedHatch") <= 0.5 ? Math.random() * (Std.random(2) * 2 - 1) : 0.0);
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
            var uid: Float = this.__uid;
            var me: pr.Game = pr.Game.ME;
            var cosVal: Float = Math.cos(uid + me.ftime * 0.1 + i * 2);
            e.scaleY = 1.0 + 0.1 * cosVal;
            i++;
        }
        i = 0;
        for (e in this.gibs) {
            var eE: HSprite = e.e;
            var eSy: Float = e.sy;
            var uid2: Float = this.__uid;
            var me2: pr.Game = pr.Game.ME;
            var cosVal: Float = Math.cos(uid2 + me2.ftime * 0.03 + i * 2);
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
        for (e in this._level.getEntities(en.inter.WallEgg)) {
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
                flag2 = this.sightCheck(e);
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
            for (e in this._level.getEntities(en.Hero)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx3: Int = this.cx;
                        var cx2: Float = this.cx;
                        var xr2: Float = this.xr;
                        var value3: Float = cx2 + this.xr;
                        var eCx: Int = e.cx;
                        var eCx2: Float = e.cx;
                        var eXr: Float = e.xr;
                        var value4: Float = value3 - (eCx2 + e.xr);
                        var cy2: Int = this.cy;
                        var cy3: Float = this.cy;
                        var yr2: Float = this.yr;
                        var value5: Float = cy3 + this.yr;
                        var hei: Float;
                        hei = this.hei;
                        var value6: Float = value5 - 0.020833333333333332 * this.hei;
                        var eCy: Int = e.cy;
                        var eCy2: Float = e.cy;
                        var eYr: Float = e.yr;
                        var value7: Float = eCy2 + e.yr;
                        var eHei: Float = e.hei;
                        var value8: Float = value6 - (value7 - 0.020833333333333332 * e.hei);
                        distSq = value4 * value4 + value8 * value8;
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr0Var397_2: Bool;
                if (dist <= 10.0) {
                    tr0Var397_2 = this.sightCheck(e);
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    var cd3: tool.Cooldown = this.cd;
                    var cd2: tool.Cooldown = this.cd;
                    var rand: Float = en.inter.WallEgg.HATCH_DURATION * (0.6 + Math.random() * 0.9);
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
