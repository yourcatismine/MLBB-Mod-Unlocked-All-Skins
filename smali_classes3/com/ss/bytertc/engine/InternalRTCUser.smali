.class public Lcom/ss/bytertc/engine/InternalRTCUser;
.super Ljava/lang/Object;
.source "InternalRTCUser.java"


# instance fields
.field public metaData:Ljava/lang/String;

.field public userId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/InternalRTCUser;->userId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/bytertc/engine/InternalRTCUser;->metaData:Ljava/lang/String;

    return-void
.end method

.method private static create(Ljava/lang/String;Ljava/lang/String;)Lcom/ss/bytertc/engine/InternalRTCUser;
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/InternalRTCUser;

    invoke-direct {v0, p0, p1}, Lcom/ss/bytertc/engine/InternalRTCUser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "InternalRtcUser{userId=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/InternalRTCUser;->userId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', metaData=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/InternalRTCUser;->metaData:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
