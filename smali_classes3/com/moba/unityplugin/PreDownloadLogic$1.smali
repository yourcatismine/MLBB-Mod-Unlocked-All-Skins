.class Lcom/moba/unityplugin/PreDownloadLogic$1;
.super Ljava/lang/Object;
.source "PreDownloadLogic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/PreDownloadLogic;->onCheckSucceeded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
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

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmCheckResult()Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmCheckResult()Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;->onSucceeded()V

    :cond_0
    return-void
.end method
