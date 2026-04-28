.class Lcom/bytedance/apm/battery/internal/a$1;
.super Ljava/lang/Object;
.source "BatteryDataManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/entity/b;

.field final synthetic b:Lcom/bytedance/apm/battery/internal/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/battery/internal/a;Lcom/bytedance/apm/entity/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/internal/a$1;->b:Lcom/bytedance/apm/battery/internal/a;

    iput-object p2, p0, Lcom/bytedance/apm/battery/internal/a$1;->a:Lcom/bytedance/apm/entity/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a$1;->b:Lcom/bytedance/apm/battery/internal/a;

    iget-object v1, p0, Lcom/bytedance/apm/battery/internal/a$1;->a:Lcom/bytedance/apm/entity/b;

    invoke-static {v0, v1}, Lcom/bytedance/apm/battery/internal/a;->a(Lcom/bytedance/apm/battery/internal/a;Lcom/bytedance/apm/entity/b;)V

    return-void
.end method
