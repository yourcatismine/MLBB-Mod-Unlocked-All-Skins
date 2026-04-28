.class public final Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;
.super Ljava/lang/Object;
.source "OpenDeviceIdentifierClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Info"
.end annotation


# instance fields
.field private final isOaidTrackLimited:Z

.field private final oaid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;->oaid:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;->isOaidTrackLimited:Z

    return-void
.end method


# virtual methods
.method public getOaid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;->oaid:Ljava/lang/String;

    return-object v0
.end method

.method public isOaidTrackLimited()Z
    .locals 1

    iget-boolean v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;->isOaidTrackLimited:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Info{oaid=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;->oaid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', isOaidTrackLimited="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;->isOaidTrackLimited:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
