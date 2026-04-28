.class public Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;
.super Ljava/lang/Object;
.source "HttpDnsResponse.java"


# instance fields
.field private mNetErrorCode:I

.field private mResponse:Ljava/lang/String;

.field private mResponseCode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mResponse:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mNetErrorCode:I

    iput v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mResponseCode:I

    return-void
.end method


# virtual methods
.method public getNetErrorCode()I
    .locals 1

    iget v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mNetErrorCode:I

    return v0
.end method

.method public getResponse()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mResponse:Ljava/lang/String;

    return-object v0
.end method

.method public getResponseCode()I
    .locals 1

    iget v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mResponseCode:I

    return v0
.end method

.method public setNetErrorCode(I)V
    .locals 0

    iput p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mNetErrorCode:I

    return-void
.end method

.method public setResponse(ILjava/lang/String;)V
    .locals 0

    iput p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mResponseCode:I

    iput-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->mResponse:Ljava/lang/String;

    return-void
.end method
