.class public Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;
.super Ljava/lang/Object;
.source "InternalRemoteStreamSwitch.java"


# instance fields
.field public after_enable:Z

.field public after_video_index:I

.field public before_enable:Z

.field public before_video_index:I

.field public isScreen:Z

.field public reason:I

.field public uid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZIIZZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->uid:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->isScreen:Z

    iput p3, p0, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->before_video_index:I

    iput p4, p0, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->after_video_index:I

    iput-boolean p5, p0, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->before_enable:Z

    iput-boolean p6, p0, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->after_enable:Z

    iput p7, p0, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->reason:I

    return-void
.end method

.method public static create(Ljava/lang/String;ZIIZZI)Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;
    .locals 9

    new-instance v8, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;

    move-object v0, v8

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;-><init>(Ljava/lang/String;ZIIZZI)V

    return-object v8
.end method
