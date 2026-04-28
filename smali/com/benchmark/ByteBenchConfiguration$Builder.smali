.class public Lcom/benchmark/ByteBenchConfiguration$Builder;
.super Ljava/lang/Object;
.source "ByteBenchConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/benchmark/ByteBenchConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private aid:I

.field private appName:Ljava/lang/String;

.field private appVersion:Ljava/lang/String;

.field private baseUrl:Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private deviceModel:Ljava/lang/String;

.field private did:Ljava/lang/String;

.field private isOpenRuntimeDecision:Z

.field private libraInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private logLevel:B

.field private openDebugTools:Z

.field private status:I

.field private uid:Ljava/lang/String;

.field private updateVersionCode:J

.field private workspace:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x7

    iput-byte v0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->logLevel:B

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->isOpenRuntimeDecision:Z

    iput-boolean v0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->openDebugTools:Z

    return-void
.end method

.method static synthetic access$000(Lcom/benchmark/ByteBenchConfiguration$Builder;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->deviceModel:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->workspace:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->baseUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/benchmark/ByteBenchConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->isOpenRuntimeDecision:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->libraInfo:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/benchmark/ByteBenchConfiguration$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->openDebugTools:Z

    return p0
.end method

.method static synthetic access$200(Lcom/benchmark/ByteBenchConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->status:I

    return p0
.end method

.method static synthetic access$300(Lcom/benchmark/ByteBenchConfiguration$Builder;)I
    .locals 0

    iget p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->aid:I

    return p0
.end method

.method static synthetic access$400(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->appName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->appVersion:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/benchmark/ByteBenchConfiguration$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->updateVersionCode:J

    return-wide v0
.end method

.method static synthetic access$700(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->did:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/benchmark/ByteBenchConfiguration$Builder;)B
    .locals 0

    iget-byte p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->logLevel:B

    return p0
.end method

.method static synthetic access$900(Lcom/benchmark/ByteBenchConfiguration$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->uid:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/benchmark/ByteBenchConfiguration;
    .locals 1

    new-instance v0, Lcom/benchmark/ByteBenchConfiguration;

    invoke-direct {v0, p0}, Lcom/benchmark/ByteBenchConfiguration;-><init>(Lcom/benchmark/ByteBenchConfiguration$Builder;)V

    return-object v0
.end method

.method public isOpenRuntimeDecision(Z)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->isOpenRuntimeDecision:Z

    return-object p0
.end method

.method public setAid(I)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->aid:I

    return-object p0
.end method

.method public setAppName(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->appName:Ljava/lang/String;

    return-object p0
.end method

.method public setAppVersion(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->appVersion:Ljava/lang/String;

    return-object p0
.end method

.method public setBaseUrl(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->baseUrl:Ljava/lang/String;

    return-object p0
.end method

.method public setContext(Landroid/content/Context;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->context:Landroid/content/Context;

    return-object p0
.end method

.method public setDeviceModel(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->deviceModel:Ljava/lang/String;

    return-object p0
.end method

.method public setDid(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->did:Ljava/lang/String;

    return-object p0
.end method

.method public setLibraInfo(Ljava/util/Map;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/benchmark/ByteBenchConfiguration$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->libraInfo:Ljava/util/Map;

    return-object p0
.end method

.method public setLogLevel(B)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-byte p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->logLevel:B

    return-object p0
.end method

.method public setOpenDebugTools(Ljava/lang/Boolean;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->openDebugTools:Z

    return-object p0
.end method

.method public setStatus(I)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->status:I

    return-object p0
.end method

.method public setUid(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->uid:Ljava/lang/String;

    return-object p0
.end method

.method public setUpdateVersionCode(J)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-wide p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->updateVersionCode:J

    return-object p0
.end method

.method public setWorkspace(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$Builder;
    .locals 0

    iput-object p1, p0, Lcom/benchmark/ByteBenchConfiguration$Builder;->workspace:Ljava/lang/String;

    return-object p0
.end method
