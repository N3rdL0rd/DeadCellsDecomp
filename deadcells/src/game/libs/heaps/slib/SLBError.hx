// This file has been completely decompiled.
package libs.heaps.slib;

enum SLBError {
    NoGroupSelected;
    GroupAlreadyExists(arg0: String);
    InvalidFrameDuration(arg0: String);
    EndFrameLower(arg0: String);
    InvalidFrames(arg0: String);
    NoCurrentGroup;
    AnimFrameExceeds(arg0: String, arg1: String, arg2: Int);
    AssetImportFailed(arg0: Dynamic);
    NotSameSLBFromBatch;
}
