.class final Lcom/bytedance/apm/block/l$3;
.super Ljava/lang/Object;
.source "NpthBlock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/l;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/block/k;->a()Lcom/bytedance/apm/block/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/block/k;->d()V

    return-void
.end method
