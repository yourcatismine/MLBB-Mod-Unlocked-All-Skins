.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LoginErrorCode;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LoginErrorCode"
.end annotation


# static fields
.field public static final LOGIN_ERROR_CODE_INVALID_TOKEN:I = -0x3e8

.field public static final LOGIN_ERROR_CODE_INVALID_USER_ID:I = -0x3ea

.field public static final LOGIN_ERROR_CODE_LOGIN_FAILED:I = -0x3e9

.field public static final LOGIN_ERROR_CODE_SERVER_ERROR:I = -0x3eb

.field public static final LOGIN_ERROR_CODE_SUCCESS:I


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LoginErrorCode;->this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
