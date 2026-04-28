.class public interface abstract Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;
.super Ljava/lang/Object;
.source "IHttpDnsDepend.java"


# virtual methods
.method public abstract getAppId()Ljava/lang/String;
.end method

.method public abstract getContext()Landroid/content/Context;
.end method

.method public abstract getHttpdnsAccountID()Ljava/lang/String;
.end method

.method public abstract getHttpdnsSecretKey()Ljava/lang/String;
.end method

.method public abstract getHttpdnsTemporaryKeyTimeStamp()J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract getPreloadDomains()[Ljava/lang/String;
.end method

.method public abstract isTemporaryAuthentication()Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method
