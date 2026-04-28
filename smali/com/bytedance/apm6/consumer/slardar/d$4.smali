.class Lcom/bytedance/apm6/consumer/slardar/d$4;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "LogReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/consumer/slardar/d;->uploadRemainLogs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/consumer/slardar/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/consumer/slardar/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/d$4;->a:Lcom/bytedance/apm6/consumer/slardar/d;

    invoke-direct {p0}, Lcom/bytedance/apm6/util/timetask/a;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d$4;->a:Lcom/bytedance/apm6/consumer/slardar/d;

    invoke-static {v0}, Lcom/bytedance/apm6/consumer/slardar/d;->c(Lcom/bytedance/apm6/consumer/slardar/d;)Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->list()[Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/d$4;->a:Lcom/bytedance/apm6/consumer/slardar/d;

    invoke-static {v1}, Lcom/bytedance/apm6/consumer/slardar/d;->a(Lcom/bytedance/apm6/consumer/slardar/d;)V

    goto :goto_0

    :cond_0
    return-void
.end method
