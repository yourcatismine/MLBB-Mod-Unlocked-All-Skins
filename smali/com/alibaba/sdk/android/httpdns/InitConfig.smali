.class public Lcom/alibaba/sdk/android/httpdns/InitConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;
    }
.end annotation


# static fields
.field public static final NOT_SET:Ljava/lang/String;

.field private static final configs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/alibaba/sdk/android/httpdns/InitConfig;",
            ">;"
        }
    .end annotation
.end field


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
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->configs:Ljava/util/HashMap;

    const/4 v0, 0x0

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->NOT_SET:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$000(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->enableExpiredIp:Z

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$100(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->enableCacheIp:Z

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$200(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->timeout:I

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$300(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->enableHttps:Z

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$400(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->ipProbeItems:Ljava/util/List;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$500(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->region:Ljava/lang/String;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$600(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    move-result-object v0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->access$700(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->hostListWithFixedIp:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;Lcom/alibaba/sdk/android/httpdns/InitConfig$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;-><init>(Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;)V

    return-void
.end method

.method static synthetic access$900(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/InitConfig;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/alibaba/sdk/android/httpdns/InitConfig;->addConfig(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/InitConfig;)V

    return-void
.end method

.method private static addConfig(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/InitConfig;)V
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static getInitConfig(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/InitConfig;
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;

    return-object p0
.end method

.method public static removeConfig(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    :goto_0
    sget-object p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    :goto_1
    return-void
.end method


# virtual methods
.method public getCacheTtlChanger()Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    return-object v0
.end method

.method public getHostListWithFixedIp()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->hostListWithFixedIp:Ljava/util/List;

    return-object v0
.end method

.method public getIpProbeItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->ipProbeItems:Ljava/util/List;

    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->region:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeout()I
    .locals 1

    iget v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->timeout:I

    return v0
.end method

.method public isEnableCacheIp()Z
    .locals 1

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->enableCacheIp:Z

    return v0
.end method

.method public isEnableExpiredIp()Z
    .locals 1

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->enableExpiredIp:Z

    return v0
.end method

.method public isEnableHttps()Z
    .locals 1

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/InitConfig;->enableHttps:Z

    return v0
.end method
