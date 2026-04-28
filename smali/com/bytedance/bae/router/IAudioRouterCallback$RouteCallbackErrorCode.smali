.class public interface abstract annotation Lcom/bytedance/bae/router/IAudioRouterCallback$RouteCallbackErrorCode;
.super Ljava/lang/Object;
.source "IAudioRouterCallback.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/router/IAudioRouterCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "RouteCallbackErrorCode"
.end annotation


# static fields
.field public static final AUDIO_MANAGER_IS_NULL:I = -0x2

.field public static final CHECK_SCO_TIME_OUT:I = -0x3

.field public static final CONTEXT_IS_NULL:I = -0x1

.field public static final INVALID_ACTIVE_DEVICE:I = -0x4

.field public static final INVALID_GET_LOOPER:I = -0x5

.field public static final INVALID_PARAMETERS:I = -0x7

.field public static final MODE_NOT_RIGHT:I = -0x6

.field public static final PERMISSION_DENIED:I = -0x8
