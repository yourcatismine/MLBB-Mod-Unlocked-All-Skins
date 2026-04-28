.class Lcom/alibaba/sdk/android/httpdns/e/o$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/probe/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/e/o$1;->a(Lcom/alibaba/sdk/android/httpdns/e/m;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/alibaba/sdk/android/httpdns/e/m$a;

.field final synthetic a:Lcom/alibaba/sdk/android/httpdns/e/o$1;


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/e/o$1;Lcom/alibaba/sdk/android/httpdns/e/m$a;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/o$1$1;->a:Lcom/alibaba/sdk/android/httpdns/e/o$1;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/o$1$1;->a:Lcom/alibaba/sdk/android/httpdns/e/m$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/o$1$1;->a:Lcom/alibaba/sdk/android/httpdns/e/o$1;

    iget-object p1, p1, Lcom/alibaba/sdk/android/httpdns/e/o$1;->b:Lcom/alibaba/sdk/android/httpdns/e/o;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/e/o;->a(Lcom/alibaba/sdk/android/httpdns/e/o;)Lcom/alibaba/sdk/android/httpdns/e/j;

    move-result-object p1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/o$1$1;->a:Lcom/alibaba/sdk/android/httpdns/e/m$a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/e/m$a;->getHost()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/o$1$1;->a:Lcom/alibaba/sdk/android/httpdns/e/m$a;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/e/m$a;->a()Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2, p2}, Lcom/alibaba/sdk/android/httpdns/e/j;->b(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method
