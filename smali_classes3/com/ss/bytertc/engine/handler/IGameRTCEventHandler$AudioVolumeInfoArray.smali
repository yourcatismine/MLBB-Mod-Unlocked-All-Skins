.class public Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;
.super Ljava/lang/Object;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioVolumeInfoArray"
.end annotation


# instance fields
.field public userNames:[Ljava/lang/String;

.field public volumes:[I


# direct methods
.method public constructor <init>([Ljava/lang/String;[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;->userNames:[Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;->volumes:[I

    return-void
.end method


# virtual methods
.method public getUserNames()[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;->userNames:[Ljava/lang/String;

    return-object v0
.end method

.method public getVolumes()[I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;->volumes:[I

    return-object v0
.end method
