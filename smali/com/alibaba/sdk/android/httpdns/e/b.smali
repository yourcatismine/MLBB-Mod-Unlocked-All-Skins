.class public Lcom/alibaba/sdk/android/httpdns/e/b;
.super Ljava/lang/Object;


# instance fields
.field a:Lcom/alibaba/sdk/android/httpdns/DegradationFilter;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/alibaba/sdk/android/httpdns/DegradationFilter;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/b;->a:Lcom/alibaba/sdk/android/httpdns/DegradationFilter;

    return-void
.end method

.method public b(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/b;->a:Lcom/alibaba/sdk/android/httpdns/DegradationFilter;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/alibaba/sdk/android/httpdns/DegradationFilter;->shouldDegradeHttpDNS(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
