.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$ErrorCode;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ErrorCode"
.end annotation


# static fields
.field public static final ERROR_CODE_APP_ID_NULL:I = -0x3ed

.field public static final ERROR_CODE_DUPLICATE_LOGIN:I = -0x3ec

.field public static final ERROR_CODE_INVALID_TOKEN:I = -0x3e8

.field public static final ERROR_CODE_JOIN_ROOM:I = -0x3e9

.field public static final ERROR_CODE_LOAD_SO_LIB:I = -0x430

.field public static final ERROR_CODE_NO_PUBLISH_PERMISSION:I = -0x3ea

.field public static final ERROR_CODE_NO_SUBSCRIBE_PERMISSION:I = -0x3eb

.field public static final ERROR_CODE_OVER_SCREEN_PUBLISH_LIMIT:I = -0x439

.field public static final ERROR_CODE_OVER_STREAM_PUBLISH_LIMIT:I = -0x438

.field public static final ERROR_CODE_OVER_SUBSCRIBE_LIMIT:I = -0x42e

.field public static final ERROR_CODE_OVER_VIDEO_PUBLISH_LIMIT:I = -0x43a


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$ErrorCode;->this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
