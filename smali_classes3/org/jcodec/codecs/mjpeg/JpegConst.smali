.class public Lorg/jcodec/codecs/mjpeg/JpegConst;
.super Ljava/lang/Object;
.source "JpegConst.java"


# static fields
.field public static final APP0:I = 0xe0

.field public static final APP1:I = 0xe1

.field public static final APP2:I = 0xe2

.field public static final APP3:I = 0xe3

.field public static final APP4:I = 0xe4

.field public static final APP5:I = 0xe5

.field public static final APP6:I = 0xe6

.field public static final APP7:I = 0xe7

.field public static final APP8:I = 0xe8

.field public static final APP9:I = 0xe9

.field public static final APPA:I = 0xea

.field public static final APPB:I = 0xeb

.field public static final APPC:I = 0xec

.field public static final APPD:I = 0xed

.field public static final APPE:I = 0xee

.field public static final APPF:I = 0xef

.field public static final CAC_DEFAULT:Lorg/jcodec/common/io/VLC;

.field public static final CDC_DEFAULT:Lorg/jcodec/common/io/VLC;

.field public static final COM:I = 0xfe

.field public static DEFAULT_QUANT_CHROMA:[I = null

.field public static DEFAULT_QUANT_LUMA:[I = null

.field public static final DHT:I = 0xc4

.field public static final DQT:I = 0xdb

.field public static final DRI:I = 0xdd

.field public static final EOI:I = 0xd9

.field public static final RST0:I = 0xd0

.field public static final RST1:I = 0xd1

.field public static final RST2:I = 0xd2

.field public static final RST3:I = 0xd3

.field public static final RST4:I = 0xd4

.field public static final RST5:I = 0xd5

.field public static final RST6:I = 0xd6

.field public static final RST7:I = 0xd7

.field public static final SOF0:I = 0xc0

.field public static final SOF1:I = 0xc1

.field public static final SOF2:I = 0xc2

.field public static final SOF3:I = 0xc3

.field public static final SOI:I = 0xd8

.field public static final SOS:I = 0xda

.field public static final YAC_DEFAULT:Lorg/jcodec/common/io/VLC;

.field public static final YDC_DEFAULT:Lorg/jcodec/common/io/VLC;

.field private static final names:[Ljava/lang/String;

.field public static final naturalOrder:[I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0x40

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lorg/jcodec/codecs/mjpeg/JpegConst;->naturalOrder:[I

    new-instance v1, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v1}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const/4 v2, 0x0

    const-string v3, "00"

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v4, "010"

    const/4 v5, 0x1

    invoke-virtual {v1, v5, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v4, "011"

    const/4 v6, 0x2

    invoke-virtual {v1, v6, v4}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/4 v4, 0x3

    const-string v7, "100"

    invoke-virtual {v1, v4, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "101"

    const/4 v9, 0x4

    invoke-virtual {v1, v9, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "110"

    const/4 v10, 0x5

    invoke-virtual {v1, v10, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1110"

    const/4 v11, 0x6

    invoke-virtual {v1, v11, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "11110"

    const/4 v12, 0x7

    invoke-virtual {v1, v12, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "111110"

    const/16 v13, 0x8

    invoke-virtual {v1, v13, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111110"

    const/16 v14, 0x9

    invoke-virtual {v1, v14, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "11111110"

    const/16 v15, 0xa

    invoke-virtual {v1, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb

    const-string v0, "111111110"

    invoke-virtual {v1, v8, v0}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->YDC_DEFAULT:Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "01"

    invoke-virtual {v0, v5, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "10"

    invoke-virtual {v0, v6, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "110"

    invoke-virtual {v0, v4, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1110"

    invoke-virtual {v0, v9, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "11110"

    invoke-virtual {v0, v10, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "111110"

    invoke-virtual {v0, v11, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111110"

    invoke-virtual {v0, v12, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "11111110"

    invoke-virtual {v0, v13, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "111111110"

    invoke-virtual {v0, v14, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111110"

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb

    const-string v15, "11111111110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->CDC_DEFAULT:Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    const-string v8, "1010"

    invoke-virtual {v0, v2, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0, v5, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0, v6, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0, v4, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1011"

    invoke-virtual {v0, v9, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "11010"

    invoke-virtual {v0, v10, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111000"

    invoke-virtual {v0, v11, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "11111000"

    invoke-virtual {v0, v12, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111110110"

    invoke-virtual {v0, v13, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111110000010"

    invoke-virtual {v0, v14, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111110000011"

    const/16 v15, 0xa

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x11

    const-string v15, "1100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x12

    const-string v15, "11011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x13

    const-string v15, "1111001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x14

    const-string v15, "111110110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x15

    const-string v15, "11111110110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x16

    const-string v15, "1111111110000100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x17

    const-string v15, "1111111110000101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x18

    const-string v15, "1111111110000110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x19

    const-string v15, "1111111110000111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x1a

    const-string v15, "1111111110001000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x21

    const-string v15, "11100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x22

    const-string v15, "11111001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x23

    const-string v15, "1111110111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x24

    const-string v15, "111111110100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x25

    const-string v15, "1111111110001001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x26

    const-string v15, "1111111110001010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x27

    const-string v15, "1111111110001011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x28

    const-string v15, "1111111110001100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x29

    const-string v15, "1111111110001101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x2a

    const-string v15, "1111111110001110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x31

    const-string v15, "111010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x32

    const-string v15, "111110111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x33

    const-string v15, "111111110101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x34

    const-string v15, "1111111110001111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x35

    const-string v15, "1111111110010000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x36

    const-string v15, "1111111110010001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x37

    const-string v15, "1111111110010010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x38

    const-string v15, "1111111110010011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x39

    const-string v15, "1111111110010100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x3a

    const-string v15, "1111111110010101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x41

    const-string v15, "111011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x42

    const-string v15, "1111111000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x43

    const-string v15, "1111111110010110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x44

    const-string v15, "1111111110010111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x45

    const-string v15, "1111111110011000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x46

    const-string v15, "1111111110011001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x47

    const-string v15, "1111111110011010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x48

    const-string v15, "1111111110011011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x49

    const-string v15, "1111111110011100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x4a

    const-string v15, "1111111110011101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x51

    const-string v15, "1111010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x52

    const-string v15, "11111110111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x53

    const-string v15, "1111111110011110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x54

    const-string v15, "1111111110011111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x55

    const-string v15, "1111111110100000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x56

    const-string v15, "1111111110100001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x57

    const-string v15, "1111111110100010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x58

    const-string v15, "1111111110100011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x59

    const-string v15, "1111111110100100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x5a

    const-string v15, "1111111110100101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x61

    const-string v15, "1111011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x62

    const-string v15, "111111110110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x63

    const-string v15, "1111111110100110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x64

    const-string v15, "1111111110100111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x65

    const-string v15, "1111111110101000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x66

    const-string v15, "1111111110101001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x67

    const-string v15, "1111111110101010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x68

    const-string v15, "1111111110101011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x69

    const-string v15, "1111111110101100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x6a

    const-string v15, "1111111110101101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x71

    const-string v15, "11111010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x72

    const-string v15, "111111110111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x73

    const-string v15, "1111111110101110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x74

    const-string v15, "1111111110101111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x75

    const-string v15, "1111111110110000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x76

    const-string v15, "1111111110110001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x77

    const-string v15, "1111111110110010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x78

    const-string v15, "1111111110110011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x79

    const-string v15, "1111111110110100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x7a

    const-string v15, "1111111110110101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x81

    const-string v15, "111111000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x82

    const-string v15, "111111111000000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x83

    const-string v15, "1111111110110110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x84

    const-string v15, "1111111110110111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x85

    const-string v15, "1111111110111000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x86

    const-string v15, "1111111110111001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x87

    const-string v15, "1111111110111010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x88

    const-string v15, "1111111110111011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x89

    const-string v15, "1111111110111100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x8a

    const-string v15, "1111111110111101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x91

    const-string v15, "111111001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x92

    const-string v15, "1111111110111110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x93

    const-string v15, "1111111110111111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x94

    const-string v15, "1111111111000000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x95

    const-string v15, "1111111111000001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x96

    const-string v15, "1111111111000010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x97

    const-string v15, "1111111111000011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x98

    const-string v15, "1111111111000100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x99

    const-string v15, "1111111111000101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0x9a

    const-string v15, "1111111111000110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa1

    const-string v15, "111111010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa2

    const-string v15, "1111111111000111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa3

    const-string v15, "1111111111001000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa4

    const-string v15, "1111111111001001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa5

    const-string v15, "1111111111001010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa6

    const-string v15, "1111111111001011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa7

    const-string v15, "1111111111001100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa8

    const-string v15, "1111111111001101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xa9

    const-string v15, "1111111111001110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xaa

    const-string v15, "1111111111001111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb1

    const-string v15, "1111111001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb2

    const-string v15, "1111111111010000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb3

    const-string v15, "1111111111010001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb4

    const-string v15, "1111111111010010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb5

    const-string v15, "1111111111010011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb6

    const-string v15, "1111111111010100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb7

    const-string v15, "1111111111010101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb8

    const-string v15, "1111111111010110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xb9

    const-string v15, "1111111111010111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xba

    const-string v15, "1111111111011000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111010"

    const/16 v15, 0xc1

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111111011001"

    const/16 v15, 0xc2

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111111011010"

    const/16 v15, 0xc3

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111111011011"

    const/16 v15, 0xc4

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xc5

    const-string v15, "1111111111011100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xc6

    const-string v15, "1111111111011101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xc7

    const-string v15, "1111111111011110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xc8

    const-string v15, "1111111111011111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xc9

    const-string v15, "1111111111100000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xca

    const-string v15, "1111111111100001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "11111111000"

    const/16 v15, 0xd1

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111111100010"

    const/16 v15, 0xd2

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v8, "1111111111100011"

    const/16 v15, 0xd3

    invoke-virtual {v0, v15, v8}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xd4

    const-string v15, "1111111111100100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xd5

    const-string v15, "1111111111100101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xd6

    const-string v15, "1111111111100110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xd7

    const-string v15, "1111111111100111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xd8

    const-string v15, "1111111111101000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xd9

    const-string v15, "1111111111101001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xda

    const-string v15, "1111111111101010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe1

    const-string v15, "1111111111101011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe2

    const-string v15, "1111111111101100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe3

    const-string v15, "1111111111101101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe4

    const-string v15, "1111111111101110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe5

    const-string v15, "1111111111101111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe6

    const-string v15, "1111111111110000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe7

    const-string v15, "1111111111110001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe8

    const-string v15, "1111111111110010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xe9

    const-string v15, "1111111111110011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xea

    const-string v15, "1111111111110100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf0

    const-string v15, "11111111001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf1

    const-string v15, "1111111111110101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf2

    const-string v15, "1111111111110110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf3

    const-string v15, "1111111111110111"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf4

    const-string v15, "1111111111111000"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf5

    const-string v15, "1111111111111001"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf6

    const-string v15, "1111111111111010"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf7

    const-string v15, "1111111111111011"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf8

    const-string v15, "1111111111111100"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xf9

    const-string v15, "1111111111111101"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v8, 0xfa

    const-string v15, "1111111111111110"

    invoke-virtual {v0, v8, v15}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->YAC_DEFAULT:Lorg/jcodec/common/io/VLC;

    new-instance v0, Lorg/jcodec/common/io/VLCBuilder;

    invoke-direct {v0}, Lorg/jcodec/common/io/VLCBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0, v5, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0, v6, v7}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1010"

    invoke-virtual {v0, v4, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11000"

    invoke-virtual {v0, v9, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11001"

    invoke-virtual {v0, v10, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "111000"

    invoke-virtual {v0, v11, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111000"

    invoke-virtual {v0, v12, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "111110100"

    invoke-virtual {v0, v13, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111110110"

    invoke-virtual {v0, v14, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "111111110100"

    const/16 v3, 0xa

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x11

    const-string v3, "1011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x12

    const-string v3, "111001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x13

    const-string v3, "11110110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x14

    const-string v3, "111110101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x15

    const-string v3, "11111110110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x16

    const-string v3, "111111110101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x17

    const-string v3, "1111111110001000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x18

    const-string v3, "1111111110001001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x19

    const-string v3, "1111111110001010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x1a

    const-string v3, "1111111110001011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x21

    const-string v3, "11010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x22

    const-string v3, "11110111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x23

    const-string v3, "1111110111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x24

    const-string v3, "111111110110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x25

    const-string v3, "111111111000010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x26

    const-string v3, "1111111110001100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x27

    const-string v3, "1111111110001101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x28

    const-string v3, "1111111110001110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x29

    const-string v3, "1111111110001111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x2a

    const-string v3, "1111111110010000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x31

    const-string v3, "11011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x32

    const-string v3, "11111000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x33

    const-string v3, "1111111000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x34

    const-string v3, "111111110111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x35

    const-string v3, "1111111110010001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x36

    const-string v3, "1111111110010010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x37

    const-string v3, "1111111110010011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x38

    const-string v3, "1111111110010100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x39

    const-string v3, "1111111110010101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x3a

    const-string v3, "1111111110010110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x41

    const-string v3, "111010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x42

    const-string v3, "111110110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x43

    const-string v3, "1111111110010111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x44

    const-string v3, "1111111110011000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x45

    const-string v3, "1111111110011001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x46

    const-string v3, "1111111110011010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x47

    const-string v3, "1111111110011011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x48

    const-string v3, "1111111110011100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x49

    const-string v3, "1111111110011101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x4a

    const-string v3, "1111111110011110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x51

    const-string v3, "111011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x52

    const-string v3, "1111111001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x53

    const-string v3, "1111111110011111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x54

    const-string v3, "1111111110100000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x55

    const-string v3, "1111111110100001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x56

    const-string v3, "1111111110100010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x57

    const-string v3, "1111111110100011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x58

    const-string v3, "1111111110100100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x59

    const-string v3, "1111111110100101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x5a

    const-string v3, "1111111110100110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x61

    const-string v3, "1111001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x62

    const-string v3, "11111110111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x63

    const-string v3, "1111111110100111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x64

    const-string v3, "1111111110101000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x65

    const-string v3, "1111111110101001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x66

    const-string v3, "1111111110101010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x67

    const-string v3, "1111111110101011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x68

    const-string v3, "1111111110101100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x69

    const-string v3, "1111111110101101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x6a

    const-string v3, "1111111110101110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x71

    const-string v3, "1111010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x72

    const-string v3, "11111111000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x73

    const-string v3, "1111111110101111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x74

    const-string v3, "1111111110110000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x75

    const-string v3, "1111111110110001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x76

    const-string v3, "1111111110110010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x77

    const-string v3, "1111111110110011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x78

    const-string v3, "1111111110110100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x79

    const-string v3, "1111111110110101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x7a

    const-string v3, "1111111110110110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x81

    const-string v3, "11111001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x82

    const-string v3, "1111111110110111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x83

    const-string v3, "1111111110111000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x84

    const-string v3, "1111111110111001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x85

    const-string v3, "1111111110111010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x86

    const-string v3, "1111111110111011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x87

    const-string v3, "1111111110111100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x88

    const-string v3, "1111111110111101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x89

    const-string v3, "1111111110111110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x8a

    const-string v3, "1111111110111111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x91

    const-string v3, "111110111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x92

    const-string v3, "1111111111000000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x93

    const-string v3, "1111111111000001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x94

    const-string v3, "1111111111000010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x95

    const-string v3, "1111111111000011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x96

    const-string v3, "1111111111000100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x97

    const-string v3, "1111111111000101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x98

    const-string v3, "1111111111000110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x99

    const-string v3, "1111111111000111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0x9a

    const-string v3, "1111111111001000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa1

    const-string v3, "111111000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa2

    const-string v3, "1111111111001001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa3

    const-string v3, "1111111111001010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa4

    const-string v3, "1111111111001011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa5

    const-string v3, "1111111111001100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa6

    const-string v3, "1111111111001101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa7

    const-string v3, "1111111111001110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa8

    const-string v3, "1111111111001111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xa9

    const-string v3, "1111111111010000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xaa

    const-string v3, "1111111111010001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb1

    const-string v3, "111111001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb2

    const-string v3, "1111111111010010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb3

    const-string v3, "1111111111010011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb4

    const-string v3, "1111111111010100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb5

    const-string v3, "1111111111010101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb6

    const-string v3, "1111111111010110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb7

    const-string v3, "1111111111010111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb8

    const-string v3, "1111111111011000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xb9

    const-string v3, "1111111111011001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xba

    const-string v3, "1111111111011010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "111111010"

    const/16 v3, 0xc1

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111111111011011"

    const/16 v3, 0xc2

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111111111011100"

    const/16 v3, 0xc3

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111111111011101"

    const/16 v3, 0xc4

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc5

    const-string v3, "1111111111011110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc6

    const-string v3, "1111111111011111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc7

    const-string v3, "1111111111100000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc8

    const-string v3, "1111111111100001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xc9

    const-string v3, "1111111111100010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xca

    const-string v3, "1111111111100011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "11111111001"

    const/16 v3, 0xd1

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111111111100100"

    const/16 v3, 0xd2

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const-string v1, "1111111111100101"

    const/16 v3, 0xd3

    invoke-virtual {v0, v3, v1}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd4

    const-string v3, "1111111111100110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd5

    const-string v3, "1111111111100111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd6

    const-string v3, "1111111111101000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd7

    const-string v3, "1111111111101001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd8

    const-string v3, "1111111111101010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xd9

    const-string v3, "1111111111101011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xda

    const-string v3, "1111111111101100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe1

    const-string v3, "11111111100000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe2

    const-string v3, "1111111111101101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe3

    const-string v3, "1111111111101110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe4

    const-string v3, "1111111111101111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe5

    const-string v3, "1111111111110000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe6

    const-string v3, "1111111111110001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe7

    const-string v3, "1111111111110010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe8

    const-string v3, "1111111111110011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xe9

    const-string v3, "1111111111110100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xea

    const-string v3, "1111111111110101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf0

    const-string v3, "1111111010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf1

    const-string v3, "111111111000011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf2

    const-string v3, "1111111111110110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf3

    const-string v3, "1111111111110111"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf4

    const-string v3, "1111111111111000"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf5

    const-string v3, "1111111111111001"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf6

    const-string v3, "1111111111111010"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf7

    const-string v3, "1111111111111011"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf8

    const-string v3, "1111111111111100"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xf9

    const-string v3, "1111111111111101"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    const/16 v1, 0xfa

    const-string v3, "1111111111111110"

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/VLCBuilder;->set(ILjava/lang/String;)Lorg/jcodec/common/io/VLCBuilder;

    invoke-virtual {v0}, Lorg/jcodec/common/io/VLCBuilder;->getVLC()Lorg/jcodec/common/io/VLC;

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->CAC_DEFAULT:Lorg/jcodec/common/io/VLC;

    const/16 v0, 0x100

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->names:[Ljava/lang/String;

    :goto_0
    sget-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->names:[Ljava/lang/String;

    array-length v1, v0

    if-ge v2, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "(0x"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0xc0

    const-string v2, "SOF0"

    aput-object v2, v0, v1

    const-string v1, "SOF1"

    const/16 v2, 0xc1

    aput-object v1, v0, v2

    const-string v1, "SOF2"

    const/16 v2, 0xc2

    aput-object v1, v0, v2

    const-string v1, "SOF3"

    const/16 v2, 0xc3

    aput-object v1, v0, v2

    const-string v1, "DHT"

    const/16 v2, 0xc4

    aput-object v1, v0, v2

    const/16 v1, 0xdb

    const-string v2, "DQT"

    aput-object v2, v0, v1

    const/16 v1, 0xda

    const-string v2, "SOS"

    aput-object v2, v0, v1

    const/16 v1, 0xd9

    const-string v2, "EOI"

    aput-object v2, v0, v1

    const/16 v1, 0xd8

    const-string v2, "SOI"

    aput-object v2, v0, v1

    const/16 v1, 0xe0

    const-string v2, "APP0"

    aput-object v2, v0, v1

    const/16 v1, 0xe1

    const-string v2, "APP1"

    aput-object v2, v0, v1

    const/16 v1, 0xe2

    const-string v2, "APP2"

    aput-object v2, v0, v1

    const/16 v1, 0xe3

    const-string v2, "APP3"

    aput-object v2, v0, v1

    const/16 v1, 0xe4

    const-string v2, "APP4"

    aput-object v2, v0, v1

    const/16 v1, 0xe5

    const-string v2, "APP5"

    aput-object v2, v0, v1

    const/16 v1, 0xe6

    const-string v2, "APP6"

    aput-object v2, v0, v1

    const/16 v1, 0xe7

    const-string v2, "APP7"

    aput-object v2, v0, v1

    const/16 v1, 0xe8

    const-string v2, "APP8"

    aput-object v2, v0, v1

    const/16 v1, 0xe9

    const-string v2, "APP9"

    aput-object v2, v0, v1

    const/16 v1, 0xea

    const-string v2, "APPA"

    aput-object v2, v0, v1

    const/16 v1, 0xeb

    const-string v2, "APPB"

    aput-object v2, v0, v1

    const/16 v1, 0xec

    const-string v2, "APPC"

    aput-object v2, v0, v1

    const/16 v1, 0xed

    const-string v2, "APPD"

    aput-object v2, v0, v1

    const/16 v1, 0xee

    const-string v2, "APPE"

    aput-object v2, v0, v1

    const/16 v1, 0xef

    const-string v2, "APPF"

    aput-object v2, v0, v1

    const/16 v1, 0xd0

    const-string v2, "RST0"

    aput-object v2, v0, v1

    const-string v1, "RST1"

    const/16 v2, 0xd1

    aput-object v1, v0, v2

    const-string v1, "RST2"

    const/16 v2, 0xd2

    aput-object v1, v0, v2

    const-string v1, "RST3"

    const/16 v2, 0xd3

    aput-object v1, v0, v2

    const/16 v1, 0xd4

    const-string v2, "RST4"

    aput-object v2, v0, v1

    const/16 v1, 0xd5

    const-string v2, "RST5"

    aput-object v2, v0, v1

    const/16 v1, 0xd6

    const-string v2, "RST6"

    aput-object v2, v0, v1

    const/16 v1, 0xd7

    const-string v2, "RST7"

    aput-object v2, v0, v1

    const/16 v1, 0xdd

    const-string v2, "DRI"

    aput-object v2, v0, v1

    const/16 v0, 0x40

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lorg/jcodec/codecs/mjpeg/JpegConst;->DEFAULT_QUANT_LUMA:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->DEFAULT_QUANT_CHROMA:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x8
        0x10
        0x9
        0x2
        0x3
        0xa
        0x11
        0x18
        0x20
        0x19
        0x12
        0xb
        0x4
        0x5
        0xc
        0x13
        0x1a
        0x21
        0x28
        0x30
        0x29
        0x22
        0x1b
        0x14
        0xd
        0x6
        0x7
        0xe
        0x15
        0x1c
        0x23
        0x2a
        0x31
        0x38
        0x39
        0x32
        0x2b
        0x24
        0x1d
        0x16
        0xf
        0x17
        0x1e
        0x25
        0x2c
        0x33
        0x3a
        0x3b
        0x34
        0x2d
        0x26
        0x1f
        0x27
        0x2e
        0x35
        0x3c
        0x3d
        0x36
        0x2f
        0x37
        0x3e
        0x3f
    .end array-data

    :array_1
    .array-data 4
        0x10
        0xb
        0xc
        0xe
        0xc
        0xa
        0x10
        0xe
        0xd
        0xe
        0x12
        0x11
        0x10
        0x13
        0x18
        0x28
        0x1a
        0x18
        0x16
        0x16
        0x18
        0x31
        0x24
        0x25
        0x1d
        0x28
        0x3a
        0x33
        0x3d
        0x3c
        0x39
        0x33
        0x38
        0x37
        0x40
        0x48
        0x5c
        0x4e
        0x40
        0x44
        0x57
        0x45
        0x37
        0x38
        0x50
        0x6d
        0x51
        0x57
        0x5f
        0x3e
        0x67
        0x68
        0x67
        0x62
        0x4d
        0x71
        0x79
        0x70
        0x64
        0x78
        0x5c
        0x65
        0x67
        0x63
    .end array-data

    :array_2
    .array-data 4
        0x11
        0x12
        0x12
        0x18
        0x15
        0x18
        0x2f
        0x1a
        0x1a
        0x2f
        0x63
        0x42
        0x38
        0x42
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
        0x63
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static markerToString(I)Ljava/lang/String;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/mjpeg/JpegConst;->names:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0
.end method
