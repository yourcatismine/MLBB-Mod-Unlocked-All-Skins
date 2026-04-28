.class Lcom/bytedance/crash/upload/d$1;
.super Ljava/lang/Object;
.source "CrashFileCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/upload/d;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/d$1;->a:Lcom/bytedance/crash/upload/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/d$1;->a:Lcom/bytedance/crash/upload/d;

    invoke-static {v0}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/upload/d;)V

    return-void
.end method
