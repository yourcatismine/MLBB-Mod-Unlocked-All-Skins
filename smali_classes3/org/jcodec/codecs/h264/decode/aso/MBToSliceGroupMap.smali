.class public Lorg/jcodec/codecs/h264/decode/aso/MBToSliceGroupMap;
.super Ljava/lang/Object;
.source "MBToSliceGroupMap.java"


# instance fields
.field private groups:[I

.field private indices:[I

.field private inverse:[[I


# direct methods
.method public constructor <init>([I[I[[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/aso/MBToSliceGroupMap;->groups:[I

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/aso/MBToSliceGroupMap;->indices:[I

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/aso/MBToSliceGroupMap;->inverse:[[I

    return-void
.end method


# virtual methods
.method public getGroups()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/aso/MBToSliceGroupMap;->groups:[I

    return-object v0
.end method

.method public getIndices()[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/aso/MBToSliceGroupMap;->indices:[I

    return-object v0
.end method

.method public getInverse()[[I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/aso/MBToSliceGroupMap;->inverse:[[I

    return-object v0
.end method
