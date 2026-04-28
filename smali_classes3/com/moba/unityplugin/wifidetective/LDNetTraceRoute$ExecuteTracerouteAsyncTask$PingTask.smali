.class Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;
.super Ljava/lang/Object;
.source "LDNetTraceRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PingTask"
.end annotation


# static fields
.field private static final MATCH_PING_HOST_IP:Ljava/lang/String; = "(?<=\\().*?(?=\\))"


# instance fields
.field private host:Ljava/lang/String;

.field final synthetic this$1:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;


# direct methods
.method public constructor <init>(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;->this$1:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;->host:Ljava/lang/String;

    const-string p1, "(?<=\\().*?(?=\\))"

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;->host:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method public getHost()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;->host:Ljava/lang/String;

    return-object v0
.end method
