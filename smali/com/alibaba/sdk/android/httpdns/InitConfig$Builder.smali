.class public Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/sdk/android/httpdns/InitConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

.field private enableCacheIp:Z

.field private enableExpiredIp:Z

.field private enableHttps:Z

.field private hostListWithFixedIp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ipProbeItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;",
            ">;"
        }
    .end annotation
.end field

.field private region:Ljava/lang/String;

.field private timeout:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableExpiredIp:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableCacheIp:Z

    const/16 v1, 0x3a98

    iput v1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->timeout:I

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableHttps:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->ipProbeItems:Ljava/util/List;

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/InitConfig;->NOT_SET:Ljava/lang/String;

    iput-object v1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->region:Ljava/lang/String;

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->hostListWithFixedIp:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableExpiredIp:Z

    return p0
.end method

.method static synthetic access$100(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableCacheIp:Z

    return p0
.end method

.method static synthetic access$200(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)I
    .locals 0

    iget p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->timeout:I

    return p0
.end method

.method static synthetic access$300(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableHttps:Z

    return p0
.end method

.method static synthetic access$400(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->ipProbeItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->region:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    return-object p0
.end method

.method static synthetic access$700(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->hostListWithFixedIp:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public buildFor(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/InitConfig;
    .locals 2

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/InitConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;-><init>(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;Lcom/alibaba/sdk/android/httpdns/InitConfig$1;)V

    invoke-static {p1, v0}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->access$900(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/InitConfig;)V

    return-object v0
.end method

.method public configCacheTtlChanger(Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    return-object p0
.end method

.method public configHostWithFixedIp(Ljava/util/List;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->hostListWithFixedIp:Ljava/util/List;

    return-object p0
.end method

.method public setEnableCacheIp(Z)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableCacheIp:Z

    return-object p0
.end method

.method public setEnableExpiredIp(Z)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableExpiredIp:Z

    return-object p0
.end method

.method public setEnableHttps(Z)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->enableHttps:Z

    return-object p0
.end method

.method public setIpProbeItems(Ljava/util/List;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;",
            ">;)",
            "Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->ipProbeItems:Ljava/util/List;

    return-object p0
.end method

.method public setRegion(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->region:Ljava/lang/String;

    return-object p0
.end method

.method public setTimeout(I)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    .locals 0

    iput p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->timeout:I

    return-object p0
.end method
