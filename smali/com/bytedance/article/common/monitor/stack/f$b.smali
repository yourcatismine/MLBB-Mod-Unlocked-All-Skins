.class public final enum Lcom/bytedance/article/common/monitor/stack/f$b;
.super Ljava/lang/Enum;
.source "HttpUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/article/common/monitor/stack/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/article/common/monitor/stack/f$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum MOBILE:Lcom/bytedance/article/common/monitor/stack/f$b;

.field public static final enum MOBILE_2G:Lcom/bytedance/article/common/monitor/stack/f$b;

.field public static final enum MOBILE_3G:Lcom/bytedance/article/common/monitor/stack/f$b;

.field public static final enum MOBILE_4G:Lcom/bytedance/article/common/monitor/stack/f$b;

.field public static final enum NONE:Lcom/bytedance/article/common/monitor/stack/f$b;

.field public static final enum WIFI:Lcom/bytedance/article/common/monitor/stack/f$b;

.field private static final synthetic b:[Lcom/bytedance/article/common/monitor/stack/f$b;


# instance fields
.field final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/bytedance/article/common/monitor/stack/f$b;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/article/common/monitor/stack/f$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/article/common/monitor/stack/f$b;->NONE:Lcom/bytedance/article/common/monitor/stack/f$b;

    new-instance v1, Lcom/bytedance/article/common/monitor/stack/f$b;

    const-string v3, "MOBILE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedance/article/common/monitor/stack/f$b;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/article/common/monitor/stack/f$b;->MOBILE:Lcom/bytedance/article/common/monitor/stack/f$b;

    new-instance v3, Lcom/bytedance/article/common/monitor/stack/f$b;

    const-string v5, "MOBILE_2G"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/bytedance/article/common/monitor/stack/f$b;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/bytedance/article/common/monitor/stack/f$b;->MOBILE_2G:Lcom/bytedance/article/common/monitor/stack/f$b;

    new-instance v5, Lcom/bytedance/article/common/monitor/stack/f$b;

    const-string v7, "MOBILE_3G"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/bytedance/article/common/monitor/stack/f$b;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/bytedance/article/common/monitor/stack/f$b;->MOBILE_3G:Lcom/bytedance/article/common/monitor/stack/f$b;

    new-instance v7, Lcom/bytedance/article/common/monitor/stack/f$b;

    const-string v9, "WIFI"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/bytedance/article/common/monitor/stack/f$b;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/bytedance/article/common/monitor/stack/f$b;->WIFI:Lcom/bytedance/article/common/monitor/stack/f$b;

    new-instance v9, Lcom/bytedance/article/common/monitor/stack/f$b;

    const-string v11, "MOBILE_4G"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/bytedance/article/common/monitor/stack/f$b;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/bytedance/article/common/monitor/stack/f$b;->MOBILE_4G:Lcom/bytedance/article/common/monitor/stack/f$b;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/bytedance/article/common/monitor/stack/f$b;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/bytedance/article/common/monitor/stack/f$b;->b:[Lcom/bytedance/article/common/monitor/stack/f$b;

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

    iput p3, p0, Lcom/bytedance/article/common/monitor/stack/f$b;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/article/common/monitor/stack/f$b;
    .locals 1

    const-class v0, Lcom/bytedance/article/common/monitor/stack/f$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/article/common/monitor/stack/f$b;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/article/common/monitor/stack/f$b;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/stack/f$b;->b:[Lcom/bytedance/article/common/monitor/stack/f$b;

    invoke-virtual {v0}, [Lcom/bytedance/article/common/monitor/stack/f$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/article/common/monitor/stack/f$b;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/bytedance/article/common/monitor/stack/f$b;->a:I

    return v0
.end method
