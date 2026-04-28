.class public Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;
.super Ljava/lang/Object;
.source "VideoPreprocessorConfig.java"


# instance fields
.field public required_pixel_format:Lcom/ss/bytertc/engine/data/VideoPixelFormat;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;->required_pixel_format:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    return-void
.end method
