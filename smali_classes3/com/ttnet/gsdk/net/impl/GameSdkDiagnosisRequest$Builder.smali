.class public abstract Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
.super Ljava/lang/Object;
.source "GameSdkDiagnosisRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract build()Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;
.end method

.method public abstract setMultiNetAction(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
.end method

.method public abstract setNetDetectType(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
.end method

.method public abstract setRequestType(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
.end method

.method public abstract setTargets(Ljava/util/List;)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;"
        }
    .end annotation
.end method

.method public abstract setTimeout(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
.end method
