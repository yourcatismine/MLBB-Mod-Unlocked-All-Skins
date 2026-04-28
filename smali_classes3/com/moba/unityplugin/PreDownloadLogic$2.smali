.class Lcom/moba/unityplugin/PreDownloadLogic$2;
.super Ljava/lang/Object;
.source "PreDownloadLogic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callbackErrorMsg:Ljava/lang/String;

.field final synthetic val$errorCode:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/PreDownloadLogic$2;->val$errorCode:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    iput-object p2, p0, Lcom/moba/unityplugin/PreDownloadLogic$2;->val$callbackErrorMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmCheckResult()Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmCheckResult()Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/PreDownloadLogic$2;->val$errorCode:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    iget-object v2, p0, Lcom/moba/unityplugin/PreDownloadLogic$2;->val$callbackErrorMsg:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;->onFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
