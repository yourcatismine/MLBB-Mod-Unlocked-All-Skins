.class public final enum Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;
.super Ljava/lang/Enum;
.source "DnsRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedancehttpdns/httpdns/DnsRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CacheStaleReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field public static final enum CACHE_STALE_BOTH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field public static final enum CACHE_STALE_EXPIRED:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field public static final enum CACHE_STALE_NETCHANGED:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field public static final enum CACHE_UNSET:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field public static final enum CACHE_VALID:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field public static final enum PRELOAD_BATCH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field public static final enum REFRESH_BATCH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const-string v1, "CACHE_UNSET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_UNSET:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    new-instance v1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const-string v3, "CACHE_VALID"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_VALID:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    new-instance v3, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const-string v5, "CACHE_STALE_BOTH"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_STALE_BOTH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    new-instance v5, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const-string v7, "CACHE_STALE_NETCHANGED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_STALE_NETCHANGED:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    new-instance v7, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const-string v9, "CACHE_STALE_EXPIRED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_STALE_EXPIRED:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    new-instance v9, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const-string v11, "PRELOAD_BATCH"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->PRELOAD_BATCH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    new-instance v11, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const-string v13, "REFRESH_BATCH"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->REFRESH_BATCH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const/4 v13, 0x7

    new-array v13, v13, [Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    sput-object v13, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->$VALUES:[Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;
    .locals 1

    const-class v0, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    return-object p0
.end method

.method public static values()[Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;
    .locals 1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->$VALUES:[Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    invoke-virtual {v0}, [Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    return-object v0
.end method
