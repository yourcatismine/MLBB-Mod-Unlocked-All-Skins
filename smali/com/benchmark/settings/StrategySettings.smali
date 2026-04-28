.class public Lcom/benchmark/settings/StrategySettings;
.super Ljava/lang/Object;
.source "StrategySettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/benchmark/settings/StrategySettings$Builder;
    }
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

.field private mOpenRealTimeDecision:Z

.field private mSecondAppId:I

.field private mSecretKey:Ljava/lang/String;

.field private mTryCount:I

.field private mUpdateInterval:J


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/benchmark/settings/StrategySettings;->mUpdateInterval:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/benchmark/settings/StrategySettings;->mOpenRealTimeDecision:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/benchmark/settings/StrategySettings;->mClientInfoMap:Ljava/util/HashMap;

    const/4 v1, 0x0

    iput v1, p0, Lcom/benchmark/settings/StrategySettings;->mSecondAppId:I

    iput v0, p0, Lcom/benchmark/settings/StrategySettings;->mTryCount:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/benchmark/settings/StrategySettings;->mByteBenchId:I

    return-void
.end method

.method private constructor <init>(Lcom/benchmark/settings/StrategySettings$Builder;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/benchmark/settings/StrategySettings;->mUpdateInterval:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/benchmark/settings/StrategySettings;->mOpenRealTimeDecision:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/benchmark/settings/StrategySettings;->mClientInfoMap:Ljava/util/HashMap;

    const/4 v1, 0x0

    iput v1, p0, Lcom/benchmark/settings/StrategySettings;->mSecondAppId:I

    iput v0, p0, Lcom/benchmark/settings/StrategySettings;->mTryCount:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/benchmark/settings/StrategySettings;->mByteBenchId:I

    invoke-static {p1}, Lcom/benchmark/settings/StrategySettings$Builder;->access$000(Lcom/benchmark/settings/StrategySettings$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/benchmark/settings/StrategySettings;->mUpdateInterval:J

    invoke-static {p1}, Lcom/benchmark/settings/StrategySettings$Builder;->access$100(Lcom/benchmark/settings/StrategySettings$Builder;)I

    move-result v0

    iput v0, p0, Lcom/benchmark/settings/StrategySettings;->mSecondAppId:I

    invoke-static {p1}, Lcom/benchmark/settings/StrategySettings$Builder;->access$200(Lcom/benchmark/settings/StrategySettings$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/settings/StrategySettings;->mAccessKey:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/settings/StrategySettings$Builder;->access$300(Lcom/benchmark/settings/StrategySettings$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/settings/StrategySettings;->mSecretKey:Ljava/lang/String;

    invoke-static {p1}, Lcom/benchmark/settings/StrategySettings$Builder;->access$400(Lcom/benchmark/settings/StrategySettings$Builder;)Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/settings/StrategySettings;->mClientInfoMap:Ljava/util/HashMap;

    invoke-static {p1}, Lcom/benchmark/settings/StrategySettings$Builder;->access$500(Lcom/benchmark/settings/StrategySettings$Builder;)I

    move-result v0

    iput v0, p0, Lcom/benchmark/settings/StrategySettings;->mTryCount:I

    invoke-static {p1}, Lcom/benchmark/settings/StrategySettings$Builder;->access$600(Lcom/benchmark/settings/StrategySettings$Builder;)I

    move-result p1

    iput p1, p0, Lcom/benchmark/settings/StrategySettings;->mByteBenchId:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/benchmark/settings/StrategySettings$Builder;Lcom/benchmark/settings/StrategySettings$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/benchmark/settings/StrategySettings;-><init>(Lcom/benchmark/settings/StrategySettings$Builder;)V

    return-void
.end method


# virtual methods
.method public getAccessKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/settings/StrategySettings;->mAccessKey:Ljava/lang/String;

    return-object v0
.end method

.method public getByteBenchId()I
    .locals 1

    iget v0, p0, Lcom/benchmark/settings/StrategySettings;->mByteBenchId:I

    return v0
.end method

.method public getClientInfoMap()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/benchmark/settings/StrategySettings;->mClientInfoMap:Ljava/util/HashMap;

    return-object v0
.end method

.method public getSecondAppId()I
    .locals 1

    iget v0, p0, Lcom/benchmark/settings/StrategySettings;->mSecondAppId:I

    return v0
.end method

.method public getSecretKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/settings/StrategySettings;->mSecretKey:Ljava/lang/String;

    return-object v0
.end method

.method public getTryCount()I
    .locals 1

    iget v0, p0, Lcom/benchmark/settings/StrategySettings;->mTryCount:I

    return v0
.end method

.method public getUpdateInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/benchmark/settings/StrategySettings;->mUpdateInterval:J

    return-wide v0
.end method

.method public isOpenRealTimeDecision()Z
    .locals 1

    iget-boolean v0, p0, Lcom/benchmark/settings/StrategySettings;->mOpenRealTimeDecision:Z

    return v0
.end method
