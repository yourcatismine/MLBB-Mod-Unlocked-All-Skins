.class public abstract Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;
.super Ljava/lang/Object;
.source "GameSdkDiagnosisRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;,
        Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract cancel()V
.end method

.method public abstract doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract start()V
.end method
