.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQuality;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NetworkQuality"
.end annotation


# static fields
.field public static final NETWORK_QUALITY_BAD:I = 0x4

.field public static final NETWORK_QUALITY_EXCELLENT:I = 0x1

.field public static final NETWORK_QUALITY_GOOD:I = 0x2

.field public static final NETWORK_QUALITY_POOR:I = 0x3

.field public static final NETWORK_QUALITY_UNKNOWN:I = 0x0

.field public static final NETWORK_QUALITY_VERY_BAD:I = 0x5


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkQuality;->this$0:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
