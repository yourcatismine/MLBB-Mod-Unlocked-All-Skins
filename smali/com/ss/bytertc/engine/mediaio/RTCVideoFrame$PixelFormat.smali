.class public interface abstract annotation Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame$PixelFormat;
.super Ljava/lang/Object;
.source "RTCVideoFrame.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "PixelFormat"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final I420:I = 0x1

.field public static final NV21:I = 0x3

.field public static final TEXTURE_2D:I = 0xa

.field public static final TEXTURE_OES:I = 0xb

.field public static final UNKNOW:I
