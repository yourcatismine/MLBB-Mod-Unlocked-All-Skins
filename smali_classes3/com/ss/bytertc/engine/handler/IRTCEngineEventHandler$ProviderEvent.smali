.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$ProviderEvent;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ProviderEvent"
.end annotation


# static fields
.field public static final PROVIDER_EVENT_ADD_STREAM:I = 0x2

.field public static final PROVIDER_EVENT_ICE_COMPLETE:I = 0x5

.field public static final PROVIDER_EVENT_JOIN_ROOM:I = 0x1

.field public static final PROVIDER_EVENT_RECV_ANSWER:I = 0x4

.field public static final PROVIDER_EVENT_START_PUBORSUB:I = 0x3


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$ProviderEvent;->this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
