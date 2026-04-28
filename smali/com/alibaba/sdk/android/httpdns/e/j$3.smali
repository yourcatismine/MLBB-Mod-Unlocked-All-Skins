.class Lcom/alibaba/sdk/android/httpdns/e/j$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/e/j;->a(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/e/h;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/alibaba/sdk/android/httpdns/e/j;

.field final synthetic b:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/e/j;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/j$3;->b:Lcom/alibaba/sdk/android/httpdns/e/j;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/j$3;->b:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/j$3;->b:Lcom/alibaba/sdk/android/httpdns/e/j;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/e/j;->a(Lcom/alibaba/sdk/android/httpdns/e/j;)Lcom/alibaba/sdk/android/httpdns/a/b;

    move-result-object v0

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/j$3;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/httpdns/a/b;->b(Ljava/util/List;)V

    return-void
.end method
