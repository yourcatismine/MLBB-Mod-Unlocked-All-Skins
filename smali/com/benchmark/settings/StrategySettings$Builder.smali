.class public Lcom/benchmark/settings/StrategySettings$Builder;
.super Ljava/lang/Object;
.source "StrategySettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/benchmark/settings/StrategySettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mAccessKey:Ljava/lang/String;

.field private mByteBenchId:I

.field private mClientInfoMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSecondAppId:I

.field private mSecretKey:Ljava/lang/String;

.field private mTryCount:I

.field private mUpdateInterval:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mUpdateInterval:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mClientInfoMap:Ljava/util/HashMap;

    const/4 v0, 0x0

    iput v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mSecondAppId:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mTryCount:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mByteBenchId:I

    return-void
.end method

.method static synthetic access$000(Lcom/benchmark/settings/StrategySettings$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mUpdateInterval:J

    return-wide v0
.end method

.method static synthetic access$100(Lcom/benchmark/settings/StrategySettings$Builder;)I
    .locals 0

    iget p0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mSecondAppId:I

    return p0
.end method

.method static synthetic access$200(Lcom/benchmark/settings/StrategySettings$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mAccessKey:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/benchmark/settings/StrategySettings$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mSecretKey:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/benchmark/settings/StrategySettings$Builder;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mClientInfoMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$500(Lcom/benchmark/settings/StrategySettings$Builder;)I
    .locals 0

    iget p0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mTryCount:I

    return p0
.end method

.method static synthetic access$600(Lcom/benchmark/settings/StrategySettings$Builder;)I
    .locals 0

    iget p0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mByteBenchId:I

    return p0
.end method


# virtual methods
.method public build()Lcom/benchmark/settings/StrategySettings;
    .locals 2

    new-instance v0, Lcom/benchmark/settings/StrategySettings;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/benchmark/settings/StrategySettings;-><init>(Lcom/benchmark/settings/StrategySettings$Builder;Lcom/benchmark/settings/StrategySettings$1;)V

    return-object v0
.end method

.method public setAccessKey(Ljava/lang/String;)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mAccessKey:Ljava/lang/String;

    return-object p0
.end method

.method public setByteBenchId(I)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0

    iput p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mByteBenchId:I

    return-object p0
.end method

.method public setClientInfo(Ljava/util/HashMap;)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/benchmark/settings/StrategySettings$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mClientInfoMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public setSecondAppId(I)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0

    iput p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mSecondAppId:I

    return-object p0
.end method

.method public setSecretKey(Ljava/lang/String;)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mSecretKey:Ljava/lang/String;

    return-object p0
.end method

.method public setTryCount(I)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0

    iput p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mTryCount:I

    return-object p0
.end method

.method public setUpdateInterval(J)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0

    iput-wide p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mUpdateInterval:J

    return-object p0
.end method

.method public withInterInHours(I)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 4

    mul-int/lit8 p1, p1, 0x3c

    mul-int/lit8 p1, p1, 0x3c

    int-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iput-wide v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mUpdateInterval:J

    return-object p0
.end method

.method public withIntervalInMilliseconds(J)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 0

    iput-wide p1, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mUpdateInterval:J

    return-object p0
.end method

.method public withIntervalInMinutes(I)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 4

    mul-int/lit8 p1, p1, 0x3c

    int-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iput-wide v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mUpdateInterval:J

    return-object p0
.end method

.method public withIntervalInSecond(I)Lcom/benchmark/settings/StrategySettings$Builder;
    .locals 4

    int-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iput-wide v0, p0, Lcom/benchmark/settings/StrategySettings$Builder;->mUpdateInterval:J

    return-object p0
.end method
