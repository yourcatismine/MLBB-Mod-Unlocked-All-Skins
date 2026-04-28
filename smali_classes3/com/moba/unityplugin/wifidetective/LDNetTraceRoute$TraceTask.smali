.class Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;
.super Ljava/lang/Object;
.source "LDNetTraceRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TraceTask"
.end annotation


# instance fields
.field private hop:I

.field private final host:Ljava/lang/String;

.field final synthetic this$0:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;


# direct methods
.method public constructor <init>(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->this$0:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->host:Ljava/lang/String;

    iput p3, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->hop:I

    return-void
.end method


# virtual methods
.method public getHop()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->hop:I

    return v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->host:Ljava/lang/String;

    return-object v0
.end method

.method public setHop(I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->hop:I

    return-void
.end method
