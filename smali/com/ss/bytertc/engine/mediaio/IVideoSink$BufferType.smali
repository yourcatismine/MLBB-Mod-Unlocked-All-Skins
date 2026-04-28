.class public interface abstract annotation Lcom/ss/bytertc/engine/mediaio/IVideoSink$BufferType;
.super Ljava/lang/Object;
.source "IVideoSink.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/mediaio/IVideoSink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "BufferType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final PLANAR:I = 0x2

.field public static final RAWDATA:I
