.class public Lcom/ss/bytertc/engine/data/RTCASRConfig;
.super Ljava/lang/Object;
.source "RTCASRConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;
    }
.end annotation


# instance fields
.field public accessToken:Ljava/lang/String;

.field public appId:Ljava/lang/String;

.field public authorizationType:Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

.field public cluster:Ljava/lang/String;

.field public secretKey:Ljava/lang/String;

.field public userId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig;->userId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig;->accessToken:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig;->secretKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig;->authorizationType:Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    iput-object p5, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig;->cluster:Ljava/lang/String;

    iput-object p6, p0, Lcom/ss/bytertc/engine/data/RTCASRConfig;->appId:Ljava/lang/String;

    return-void
.end method
