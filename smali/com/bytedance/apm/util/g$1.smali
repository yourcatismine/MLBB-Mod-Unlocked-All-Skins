.class Lcom/bytedance/apm/util/g$1;
.super Ljava/lang/Object;
.source "DeviceInfoUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/util/g;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Throwable;

.field final synthetic b:Lcom/bytedance/apm/util/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/util/g;Ljava/lang/Throwable;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/util/g$1;->b:Lcom/bytedance/apm/util/g;

    iput-object p2, p0, Lcom/bytedance/apm/util/g$1;->a:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/l;->getInstance()Lcom/bytedance/apm/l;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/util/g$1;->a:Ljava/lang/Throwable;

    const-string v2, "apm_error"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/l;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method
