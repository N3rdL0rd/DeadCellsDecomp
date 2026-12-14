package format.tga;

enum ImageType {
    NoImage;
    UncompressedColorMapped;
    UncompressedTrueColor;
    UncompressedBlackAndWhite;
    RunLengthColorMapped;
    RunLengthTrueColor;
    RunLengthBlackAndWhite;
    Unknown(arg0: Int);
}
