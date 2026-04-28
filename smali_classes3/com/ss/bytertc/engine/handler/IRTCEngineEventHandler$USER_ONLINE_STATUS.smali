.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$USER_ONLINE_STATUS;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "USER_ONLINE_STATUS"
.end annotation


# static fields
.field public static final USER_ONLINE_STATUS_OFFLINE:I = 0x0

.field public static final USER_ONLINE_STATUS_ONLINE:I = 0x1

.field public static final USER_ONLINE_STATUS_UNREACHABLE:I = 0x2


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$USER_ONLINE_STATUS;->this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
