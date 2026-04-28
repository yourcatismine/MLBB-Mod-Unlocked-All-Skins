.class interface abstract Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;
.super Ljava/lang/Object;
.source "GameSdkContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ttnet/gsdk/net/impl/GameSdkContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Natives"
.end annotation


# virtual methods
.method public abstract createGameSdkContextAdapter(J)J
.end method

.method public abstract createGameSdkContextConfig(ZLjava/lang/String;I)J
.end method

.method public abstract destroy(JLcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkContextAdapter"
    .end annotation
.end method

.method public abstract initRequestContextOnInitThread(JLcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkContextAdapter"
    .end annotation
.end method

.method public abstract reportNetDiagnosisUserLog(JLcom/ttnet/gsdk/net/impl/GameSdkContext;Ljava/lang/String;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkContextAdapter"
    .end annotation
.end method

.method public abstract setGetDomainDefaultJSON(JLjava/lang/String;)V
.end method

.method public abstract setMinLogLevel(I)I
.end method
