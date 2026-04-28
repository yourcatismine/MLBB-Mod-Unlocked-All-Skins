.class public interface abstract annotation Lcom/bytedance/ttgame/library/boot_manager/RunType;
.super Ljava/lang/Object;
.source "RunType.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final ASYNC:I = 0x1

.field public static final IDLE:I = 0x3

.field public static final MAIN:I
