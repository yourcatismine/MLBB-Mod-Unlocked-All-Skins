.class public final enum Lcom/bytedance/common/utility/l$a;
.super Ljava/lang/Enum;
.source "NetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/common/utility/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/common/utility/l$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DEFLATER:Lcom/bytedance/common/utility/l$a;

.field public static final enum GZIP:Lcom/bytedance/common/utility/l$a;

.field public static final enum NONE:Lcom/bytedance/common/utility/l$a;

.field private static final synthetic b:[Lcom/bytedance/common/utility/l$a;


# instance fields
.field final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/bytedance/common/utility/l$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/common/utility/l$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/common/utility/l$a;->NONE:Lcom/bytedance/common/utility/l$a;

    new-instance v1, Lcom/bytedance/common/utility/l$a;

    const-string v3, "GZIP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedance/common/utility/l$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/common/utility/l$a;->GZIP:Lcom/bytedance/common/utility/l$a;

    new-instance v3, Lcom/bytedance/common/utility/l$a;

    const-string v5, "DEFLATER"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/bytedance/common/utility/l$a;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/bytedance/common/utility/l$a;->DEFLATER:Lcom/bytedance/common/utility/l$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/bytedance/common/utility/l$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/bytedance/common/utility/l$a;->b:[Lcom/bytedance/common/utility/l$a;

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

    iput p3, p0, Lcom/bytedance/common/utility/l$a;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/common/utility/l$a;
    .locals 1

    const-class v0, Lcom/bytedance/common/utility/l$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/common/utility/l$a;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/common/utility/l$a;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/l$a;->b:[Lcom/bytedance/common/utility/l$a;

    invoke-virtual {v0}, [Lcom/bytedance/common/utility/l$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/common/utility/l$a;

    return-object v0
.end method
