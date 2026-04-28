.class public final enum Lcom/bytedancehttpdns/httpdns/DnsErrorCode;
.super Ljava/lang/Enum;
.source "DnsErrorCode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedancehttpdns/httpdns/DnsErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

.field public static final enum EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

.field public static final enum INVALID_FUTURE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

.field public static final enum INVALID_HOST:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

.field public static final enum LOCALDNS_RESOLVE_FAIL:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

.field public static final enum OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

.field public static final enum PREFER_TIMEOUT:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

.field public static final enum UNKNOWN:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;


# instance fields
.field public final mValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    new-instance v1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const/4 v3, -0x1

    const-string v4, "UNKNOWN"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->UNKNOWN:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    new-instance v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const/4 v4, -0x2

    const-string v6, "INVALID_FUTURE"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_FUTURE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    new-instance v4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const/4 v6, -0x3

    const-string v8, "EMPTY_CACHE"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    new-instance v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const/4 v8, -0x4

    const-string v10, "INVALID_HOST"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_HOST:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    new-instance v8, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const/4 v10, -0x5

    const-string v12, "PREFER_TIMEOUT"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->PREFER_TIMEOUT:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    new-instance v10, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const/4 v12, -0x6

    const-string v14, "LOCALDNS_RESOLVE_FAIL"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->LOCALDNS_RESOLVE_FAIL:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    const/4 v12, 0x7

    new-array v12, v12, [Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    aput-object v0, v12, v2

    aput-object v1, v12, v5

    aput-object v3, v12, v7

    aput-object v4, v12, v9

    aput-object v6, v12, v11

    aput-object v8, v12, v13

    aput-object v10, v12, v15

    sput-object v12, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->$VALUES:[Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsErrorCode;
    .locals 1

    const-class v0, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    return-object p0
.end method

.method public static values()[Lcom/bytedancehttpdns/httpdns/DnsErrorCode;
    .locals 1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->$VALUES:[Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    invoke-virtual {v0}, [Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    return-object v0
.end method
