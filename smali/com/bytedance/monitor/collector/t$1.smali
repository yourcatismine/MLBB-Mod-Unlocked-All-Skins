.class final Lcom/bytedance/monitor/collector/t$1;
.super Lcom/bytedance/crash/entity/f;
.source "ApmLooperMonitorUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/t;->convert(Lcom/bytedance/monitor/collector/i$e;)Lcom/bytedance/crash/entity/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/collector/i$e;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/i$e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/t$1;->a:Lcom/bytedance/monitor/collector/i$e;

    invoke-direct {p0}, Lcom/bytedance/crash/entity/f;-><init>()V

    return-void
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/t$1;->a:Lcom/bytedance/monitor/collector/i$e;

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i$e;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
