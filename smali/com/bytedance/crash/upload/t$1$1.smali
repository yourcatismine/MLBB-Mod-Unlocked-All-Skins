.class Lcom/bytedance/crash/upload/t$1$1;
.super Ljava/lang/Object;
.source "NetworkDisasterManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/t$1;->onEvent(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/upload/t$1;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/t$1;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/t$1$1;->a:Lcom/bytedance/crash/upload/t$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/t$1$1;->a:Lcom/bytedance/crash/upload/t$1;

    iget-object v0, v0, Lcom/bytedance/crash/upload/t$1;->a:Lcom/bytedance/crash/upload/t;

    invoke-static {v0}, Lcom/bytedance/crash/upload/t;->b(Lcom/bytedance/crash/upload/t;)V

    return-void
.end method
