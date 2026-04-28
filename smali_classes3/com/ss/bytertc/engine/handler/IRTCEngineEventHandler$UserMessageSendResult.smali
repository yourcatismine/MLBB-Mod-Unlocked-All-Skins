.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$UserMessageSendResult;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UserMessageSendResult"
.end annotation


# static fields
.field public static final USER_MESSAGE_SEND_RESULT_BROKEN:I = 0x2

.field public static final USER_MESSAGE_SEND_RESULT_EMPTY_USER:I = 0x68

.field public static final USER_MESSAGE_SEND_RESULT_EXCEED_MAX_LENGTH:I = 0x67

.field public static final USER_MESSAGE_SEND_RESULT_INIT:I = 0x65

.field public static final USER_MESSAGE_SEND_RESULT_NOT_JOIN:I = 0x64

.field public static final USER_MESSAGE_SEND_RESULT_NOT_LOGIN:I = 0x69

.field public static final USER_MESSAGE_SEND_RESULT_NO_CONNECTION:I = 0x66

.field public static final USER_MESSAGE_SEND_RESULT_NO_RECEIVER:I = 0x3

.field public static final USER_MESSAGE_SEND_RESULT_NO_RELAY_PATH:I = 0x4

.field public static final USER_MESSAGE_SEND_RESULT_SERVER_PARAMS_NOT_SET:I = 0x6a

.field public static final USER_MESSAGE_SEND_RESULT_SUCCESS:I = 0x0

.field public static final USER_MESSAGE_SEND_RESULT_TIMEOUT:I = 0x1

.field public static final USER_MESSAGE_SEND_RESULT_UNKNOWN:I = 0x3e8


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$UserMessageSendResult;->this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
