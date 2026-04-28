.class Lcom/bytedance/crash/upload/t$2;
.super Ljava/lang/Object;
.source "NetworkDisasterManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/t;->k()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/upload/t;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/t;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/t$2;->a:Lcom/bytedance/crash/upload/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/t$2;->a:Lcom/bytedance/crash/upload/t;

    invoke-static {v0}, Lcom/bytedance/crash/upload/t;->c(Lcom/bytedance/crash/upload/t;)V

    return-void
.end method
