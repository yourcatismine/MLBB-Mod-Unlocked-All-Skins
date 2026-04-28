.class Lcom/bytedance/apm/block/k$6;
.super Ljava/lang/Object;
.source "StackThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/k;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/k;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/k;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/k$6;->a:Lcom/bytedance/apm/block/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/block/k$6;->a:Lcom/bytedance/apm/block/k;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/k;Z)Z

    return-void
.end method
