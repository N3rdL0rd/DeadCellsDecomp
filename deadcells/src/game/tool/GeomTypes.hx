package tool;

typedef GridPoint = {
    var x: Int;
    var y: Int;
}

typedef FloatPoint = {
    var x: Float;
    var y: Float;
}

typedef CellCoord = {
    var cx: Int;
    var cy: Int;
}

typedef RgbColor = {
    var b: Int;
    var g: Int;
    var r: Int;
}

typedef HslColor = {
    var h: Float;
    var l: Float;
    var s: Float;
}

typedef TriggerRect = {
    var h: Float;
    var w: Float;
    var x: Float;
    var y: Float;
}

typedef CellBounds = {
    var xmax: Int;
    var xmin: Int;
    var ymax: Int;
    var ymin: Int;
}

typedef AlphaColor = {
    var alpha: Float;
    var color: Int;
}
