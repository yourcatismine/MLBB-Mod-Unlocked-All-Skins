.class Lcom/alibaba/sdk/android/httpdns/e/j$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/probe/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/e/j;->d(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/alibaba/sdk/android/httpdns/a/a;

.field final synthetic b:Lcom/alibaba/sdk/android/httpdns/e/j;


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/e/j;Lcom/alibaba/sdk/android/httpdns/a/a;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/j$1;->b:Lcom/alibaba/sdk/android/httpdns/e/j;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/j$1;->a:Lcom/alibaba/sdk/android/httpdns/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/j$1;->b:Lcom/alibaba/sdk/android/httpdns/e/j;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/e/j$1;->a:Lcom/alibaba/sdk/android/httpdns/a/a;

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/a/a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/alibaba/sdk/android/httpdns/e/j;->b(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method
