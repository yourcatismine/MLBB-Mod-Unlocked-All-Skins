.class public final enum Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;
.super Ljava/lang/Enum;
.source "NetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/base/utils/NetworkUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NetworkType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum MOBILE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum MOBILE_2G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum MOBILE_3G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum MOBILE_4G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum MOBILE_5G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum UNKNOWN:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

.field public static final enum WIFI:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;


# instance fields
.field final nativeInt:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const/4 v1, -0x1

    const-string v2, "UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->UNKNOWN:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    new-instance v1, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const-string v2, "NONE"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    new-instance v2, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const-string v5, "MOBILE"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v4}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    new-instance v5, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const-string v7, "MOBILE_2G"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v6}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_2G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    new-instance v7, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const-string v9, "MOBILE_3G"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v8}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_3G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    new-instance v9, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const-string v11, "WIFI"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v10}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->WIFI:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    new-instance v11, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const-string v13, "MOBILE_4G"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v12}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_4G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    new-instance v13, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const-string v15, "MOBILE_5G"

    const/4 v12, 0x7

    invoke-direct {v13, v15, v12, v14}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_5G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    const/16 v15, 0x8

    new-array v15, v15, [Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    aput-object v0, v15, v3

    aput-object v1, v15, v4

    aput-object v2, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    const/4 v0, 0x5

    aput-object v9, v15, v0

    aput-object v11, v15, v14

    aput-object v13, v15, v12

    sput-object v15, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->$VALUES:[Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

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

    iput p3, p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->nativeInt:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->$VALUES:[Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->nativeInt:I

    return v0
.end method

.method public isAvailable()Z
    .locals 1

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-eq p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
