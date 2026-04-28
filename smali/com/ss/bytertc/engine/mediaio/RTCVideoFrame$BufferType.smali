.class public interface abstract annotation Lcom/ss/bytertc/engine/mediaio/RTCVideoFrame$BufferType;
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
    name = "BufferType"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final PLANAR:I = 0x2

.field public static final RAWDATA:I = 0x0

.field public static final RTCBUFFER:I = 0x2

.field public static final TEXTURE:I = 0x1
