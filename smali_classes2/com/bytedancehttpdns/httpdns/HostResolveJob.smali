.class public Lcom/bytedancehttpdns/httpdns/HostResolveJob;
.super Ljava/lang/Object;
.source "HostResolveJob.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lcom/bytedancehttpdns/httpdns/HostResolveJob;",
        ">;"
    }
.end annotation


# instance fields
.field private mCreatedTime:J

.field private mHost:Ljava/lang/String;

.field public mHttpDnsCallback:Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;

.field private mIsLocalDnsExpired:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mHost:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mHttpDnsCallback:Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mCreatedTime:J

    iput-boolean p3, p0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mIsLocalDnsExpired:Z

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)I
    .locals 4

    iget-wide v0, p1, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mCreatedTime:J

    iget-wide v2, p0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mCreatedTime:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    cmp-long p1, v0, v2

    if-gez p1, :cond_1

    const/4 p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->compareTo(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)I

    move-result p1

    return p1
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mHost:Ljava/lang/String;

    return-object v0
.end method

.method public isLocalDnsExpired()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mIsLocalDnsExpired:Z

    return v0
.end method
