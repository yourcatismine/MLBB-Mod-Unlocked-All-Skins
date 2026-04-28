.class final enum Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;
.super Ljava/lang/Enum;
.source "JsonUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/framwork/core/sdkmonitor/f$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DANGLING_KEY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

.field public static final enum EMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

.field public static final enum EMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

.field public static final enum NONEMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

.field public static final enum NONEMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

.field public static final enum NULL:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

.field private static final synthetic a:[Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v1, "EMPTY_ARRAY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v3, "NONEMPTY_ARRAY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    new-instance v3, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v5, "EMPTY_OBJECT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    new-instance v5, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v7, "DANGLING_KEY"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->DANGLING_KEY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    new-instance v7, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v9, "NONEMPTY_OBJECT"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    new-instance v9, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v11, "NULL"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NULL:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->a:[Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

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

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;
    .locals 1

    const-class v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;
    .locals 1

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->a:[Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    invoke-virtual {v0}, [Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    return-object v0
.end method
