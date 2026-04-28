.class Lcom/alibaba/sdk/android/httpdns/d/g$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/crashdefend/CrashDefendCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/d/g;->c(Landroid/content/Context;Lcom/alibaba/sdk/android/httpdns/d/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/alibaba/sdk/android/httpdns/d/g;

.field final synthetic b:Lcom/alibaba/sdk/android/httpdns/d/d;


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/g;Lcom/alibaba/sdk/android/httpdns/d/d;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g$1;->a:Lcom/alibaba/sdk/android/httpdns/d/g;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/d/g$1;->b:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSdkClosed(I)V
    .locals 1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g$1;->b:Lcom/alibaba/sdk/android/httpdns/d/d;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->b(Z)V

    const-string p1, "sdk will not run any more"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onSdkStart(III)V
    .locals 0

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g$1;->b:Lcom/alibaba/sdk/android/httpdns/d/d;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->b(Z)V

    return-void
.end method

.method public onSdkStop(IIIJ)V
    .locals 0

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/g$1;->b:Lcom/alibaba/sdk/android/httpdns/d/d;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->b(Z)V

    const-string p1, "sdk is not safe to run"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    return-void
.end method
