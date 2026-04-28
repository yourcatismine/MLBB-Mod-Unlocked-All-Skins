.class public Lcom/alibaba/sdk/android/httpdns/e/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/sdk/android/httpdns/e/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private b:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

.field private host:Ljava/lang/String;

.field private ips:[Ljava/lang/String;

.field private ttl:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;[Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->host:Ljava/lang/String;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->b:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    iput-object p3, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->ips:[Ljava/lang/String;

    if-gtz p4, :cond_0

    const/16 p1, 0x3c

    iput p1, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->ttl:I

    goto :goto_0

    :cond_0
    iput p4, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->ttl:I

    :goto_0
    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->ttl:I

    return v0
.end method

.method public a()Lcom/alibaba/sdk/android/httpdns/RequestIpType;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->b:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getIps()[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/m$a;->ips:[Ljava/lang/String;

    return-object v0
.end method
