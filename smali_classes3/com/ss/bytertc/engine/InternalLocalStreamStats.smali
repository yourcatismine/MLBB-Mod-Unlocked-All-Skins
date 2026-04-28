.class public Lcom/ss/bytertc/engine/InternalLocalStreamStats;
.super Ljava/lang/Object;
.source "InternalLocalStreamStats.java"


# instance fields
.field public audioStats:Lcom/ss/bytertc/engine/InternalLocalAudioStats;

.field public isScreen:Z

.field public rxQuality:I

.field public txQuality:I

.field public videoStats:Lcom/ss/bytertc/engine/InternalLocalVideoStats;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalLocalAudioStats;Lcom/ss/bytertc/engine/InternalLocalVideoStats;ZII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->audioStats:Lcom/ss/bytertc/engine/InternalLocalAudioStats;

    iput-object p2, p0, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->videoStats:Lcom/ss/bytertc/engine/InternalLocalVideoStats;

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->isScreen:Z

    iput p4, p0, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->txQuality:I

    iput p5, p0, Lcom/ss/bytertc/engine/InternalLocalStreamStats;->rxQuality:I

    return-void
.end method

.method public static create(Lcom/ss/bytertc/engine/InternalLocalAudioStats;Lcom/ss/bytertc/engine/InternalLocalVideoStats;ZII)Lcom/ss/bytertc/engine/InternalLocalStreamStats;
    .locals 7

    new-instance v6, Lcom/ss/bytertc/engine/InternalLocalStreamStats;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ss/bytertc/engine/InternalLocalStreamStats;-><init>(Lcom/ss/bytertc/engine/InternalLocalAudioStats;Lcom/ss/bytertc/engine/InternalLocalVideoStats;ZII)V

    return-object v6
.end method
