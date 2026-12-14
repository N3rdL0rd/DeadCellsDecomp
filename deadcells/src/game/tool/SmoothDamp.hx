// This file has been completely decompiled.
package tool;

class SmoothDamp {
    public static function update(current: Float, target: Float, currentVelocity: tool.SmoothDamp.Ref, smoothTime: Float, maxSpeed: Float, deltaTime: Float): Float {
        smoothTime = Math.max(0.0001, smoothTime);
        var num: Float = 2.0 / smoothTime;
        var num2: Float = num * deltaTime;
        var num3: Float = 1.0 / (1.0 + num2 + 0.48 * num2 * num2 + 0.235 * num2 * num2 * num2);
        var num4: Float = current - target;
        var num5: Float = target;
        var num6: Float = maxSpeed * smoothTime;
        var min2: Float = Math.min(num4, num6);
        num4 = Math.max(min2, -num6);
        target = current - num4;
        var num7: Float = (currentVelocity.value + num * num4) * deltaTime;
        currentVelocity.value = (currentVelocity.value - num * num7) * num3;
        var num8: Float = target + (num4 + num7) * num3;
        if ((num5 - current > 0.0) == (num8 > num5)) {
            num8 = num5;
            currentVelocity.value = (num5 - num5) / deltaTime;
        }
        return num8;
    }
}

class Ref {
    public var value: Float;

    public function new(value: Float) {
        this.value = value;
    }
}
