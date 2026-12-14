// This file has been completely decompiled.
package level;

enum LinkConstraint {
    @possibilities(4) All;
    @possibilities(3) NeverDown;
    @possibilities(3) NeverUp;
    @possibilities(3) NeverRight;
    @possibilities(3) NeverLeft;
    @possibilities(2) HorizontalOnly;
    @possibilities(2) VerticalOnly;
    @possibilities(1) HorizontalLevelDirOnly;
    @possibilities(1) RightOnly;
    @possibilities(1) LeftOnly;
    @possibilities(1) UpOnly;
    @possibilities(1) DownOnly;
}
