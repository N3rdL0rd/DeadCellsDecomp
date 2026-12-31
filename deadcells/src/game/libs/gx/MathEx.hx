// From Motion Twin's mt library (mt/gx/MathEx.hx in motion-twin/WebGamesArchives), CC BY-NC-SA 4.0.
// Only the functions Dead Cells uses.
package libs.gx;

class MathEx {
	public static inline function dist(x:Float, y:Float, xx:Float, yy:Float) : Float{
		return Math.sqrt( dist2( x, y, xx, yy ));
	}

	public static inline function dist2(x:Float, y:Float, xx:Float, yy:Float) : Float{
		var sx = xx - x;
		var sy = yy - y;
		return sx * sx + sy * sy;
	}
}
