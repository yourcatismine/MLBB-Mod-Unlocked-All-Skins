.class Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;
.super Ljava/lang/Object;
.source "MPEG4DecodingContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Estimation"
.end annotation


# instance fields
.field public apm:Z

.field public dctCoefs:Z

.field public dctLines:Z

.field public forwBackMcQ:Z

.field public halfpel2:Z

.field public halfpel4:Z

.field public inter4vBlocks:Z

.field public interBlocks:Z

.field public interCae:Z

.field public interpolateMcQ:Z

.field public intraBlocks:Z

.field public intraCae:Z

.field public method:I

.field public noUpdate:Z

.field public notCodedBlocks:Z

.field public npm:Z

.field public opaque:Z

.field public quarterpel:Z

.field public sadct:Z

.field public transparent:Z

.field public upsampling:Z

.field public vlcBits:Z

.field public vlcSymbols:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext$Estimation;-><init>()V

    return-void
.end method
