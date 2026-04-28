.class public Lorg/jcodec/common/tools/MainUtils$Flag;
.super Ljava/lang/Object;
.source "MainUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/common/tools/MainUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Flag"
.end annotation


# instance fields
.field private description:Ljava/lang/String;

.field private longName:Ljava/lang/String;

.field private shortName:Ljava/lang/String;

.field private type:Lorg/jcodec/common/tools/MainUtils$FlagType;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lorg/jcodec/common/tools/MainUtils$FlagType;->ANY:Lorg/jcodec/common/tools/MainUtils$FlagType;

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$FlagType;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$FlagType;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->longName:Ljava/lang/String;

    iput-object p2, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->shortName:Ljava/lang/String;

    iput-object p3, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->description:Ljava/lang/String;

    iput-object p4, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->type:Lorg/jcodec/common/tools/MainUtils$FlagType;

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getLongName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->longName:Ljava/lang/String;

    return-object v0
.end method

.method public getShortName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->shortName:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lorg/jcodec/common/tools/MainUtils$FlagType;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Flag;->type:Lorg/jcodec/common/tools/MainUtils$FlagType;

    return-object v0
.end method
