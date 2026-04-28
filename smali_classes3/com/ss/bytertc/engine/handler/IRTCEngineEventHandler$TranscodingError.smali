.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$TranscodingError;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TranscodingError"
.end annotation


# static fields
.field public static final TRANSCODING_ERROR_INVALID_ARGUMENT:I = 0x1

.field public static final TRANSCODING_ERROR_OK:I = 0x0

.field public static final TRANSCODING_ERROR_PROCESSING:I = 0x3

.field public static final TRANSCODING_ERROR_PUBLISH:I = 0x4

.field public static final TRANSCODING_ERROR_SUBSCRIBE:I = 0x2


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$TranscodingError;->this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
