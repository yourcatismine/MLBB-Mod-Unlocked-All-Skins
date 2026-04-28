.class public interface abstract annotation Lcom/bytedance/ttgame/library/boot_manager/TriggerType;
.super Ljava/lang/Object;
.source "TriggerType.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final AFTER_DID_AND_IID_GET:I = 0x10

.field public static final AFTER_DID_GET:I = 0x2

.field public static final AFTER_MAIN_ACTIVITY:I = 0x4

.field public static final ATTACH_BASE_CONTEXT:I = 0x8

.field public static final BEFORE_MODULE_INIT:I = 0x20

.field public static final SDK_INIT:I = 0x1
