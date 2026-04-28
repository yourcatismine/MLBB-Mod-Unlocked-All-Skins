.class public Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;
.super Ljava/lang/Object;
.source "ProresConsts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/prores/ProresConsts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FrameHeader"
.end annotation


# instance fields
.field public chromaType:I

.field public frameType:I

.field public height:I

.field public payloadSize:I

.field public qMatChroma:[I

.field public qMatLuma:[I

.field public scan:[I

.field public topFieldFirst:Z

.field public width:I


# direct methods
.method public constructor <init>(IIIIZ[I[I[II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->payloadSize:I

    iput p2, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    iput p3, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    iput p4, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->frameType:I

    iput-boolean p5, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    iput-object p6, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->scan:[I

    iput-object p8, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    iput-object p7, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iput p9, p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    return-void
.end method
