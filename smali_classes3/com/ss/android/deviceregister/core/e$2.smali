.class Lcom/ss/android/deviceregister/core/e$2;
.super Ljava/lang/Object;
.source "RegisterServiceController.java"

# interfaces
.implements Lcom/ss/android/deviceregister/core/e$b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/deviceregister/core/e;->k()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ss/android/deviceregister/core/e;


# direct methods
.method constructor <init>(Lcom/ss/android/deviceregister/core/e;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e$2;->a:Lcom/ss/android/deviceregister/core/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNetworkReady()V
    .locals 1

    const-string v0, "Retry#\u76d1\u542c\u7f51\u7edc\u8bf7\u6c42\uff0c\u91cd\u65b0\u53d1\u8d77\u8bf7\u6c42"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$2;->a:Lcom/ss/android/deviceregister/core/e;

    iget-object v0, v0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v0}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e$2;->a:Lcom/ss/android/deviceregister/core/e;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/e;->tryUpdateDeviceId()V

    :cond_0
    return-void
.end method
