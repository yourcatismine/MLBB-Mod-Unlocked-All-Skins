.class public Lorg/jcodec/codecs/vpx/vp9/CodedBlock;
.super Ljava/lang/Object;
.source "CodedBlock.java"


# static fields
.field public static final EMPTY_ARR:[Lorg/jcodec/codecs/vpx/vp9/CodedBlock;


# instance fields
.field private mode:Lorg/jcodec/codecs/vpx/vp9/ModeInfo;

.field private residual:Lorg/jcodec/codecs/vpx/vp9/Residual;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    sput-object v0, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->EMPTY_ARR:[Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    return-void
.end method

.method public constructor <init>(Lorg/jcodec/codecs/vpx/vp9/ModeInfo;Lorg/jcodec/codecs/vpx/vp9/Residual;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->mode:Lorg/jcodec/codecs/vpx/vp9/ModeInfo;

    iput-object p2, p0, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->residual:Lorg/jcodec/codecs/vpx/vp9/Residual;

    return-void
.end method

.method public static read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/CodedBlock;
    .locals 8

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isKeyIntraFrame()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/ModeInfo;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    move-result-object v0

    :goto_0
    move v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, v0

    invoke-static/range {v1 .. v7}, Lorg/jcodec/codecs/vpx/vp9/Residual;->read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;Lorg/jcodec/codecs/vpx/vp9/ModeInfo;)Lorg/jcodec/codecs/vpx/vp9/Residual;

    move-result-object p0

    new-instance p1, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;

    invoke-direct {p1, v0, p0}, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;-><init>(Lorg/jcodec/codecs/vpx/vp9/ModeInfo;Lorg/jcodec/codecs/vpx/vp9/Residual;)V

    return-object p1
.end method


# virtual methods
.method public getMode()Lorg/jcodec/codecs/vpx/vp9/ModeInfo;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->mode:Lorg/jcodec/codecs/vpx/vp9/ModeInfo;

    return-object v0
.end method

.method public getResidual()Lorg/jcodec/codecs/vpx/vp9/Residual;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/vp9/CodedBlock;->residual:Lorg/jcodec/codecs/vpx/vp9/Residual;

    return-object v0
.end method
