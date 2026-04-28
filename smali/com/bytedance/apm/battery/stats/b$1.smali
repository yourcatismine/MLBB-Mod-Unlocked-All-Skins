.class Lcom/bytedance/apm/battery/stats/b$1;
.super Ljava/lang/Object;
.source "AbsBatteryValueStats.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/battery/stats/b;->a(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/bytedance/apm/battery/stats/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/battery/stats/b;Z)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/stats/b$1;->b:Lcom/bytedance/apm/battery/stats/b;

    iput-boolean p2, p0, Lcom/bytedance/apm/battery/stats/b$1;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/battery/stats/b$1;->b:Lcom/bytedance/apm/battery/stats/b;

    iget-boolean v1, p0, Lcom/bytedance/apm/battery/stats/b$1;->a:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/battery/stats/b;->b(Z)V

    return-void
.end method
