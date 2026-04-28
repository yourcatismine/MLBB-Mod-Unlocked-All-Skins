.class Lcom/bytedance/common/utility/Logger$a$a;
.super Ljava/lang/Object;
.source "Logger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/common/utility/Logger$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/common/utility/Logger$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/common/utility/Logger$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/utility/Logger$a;-><init>(Lcom/bytedance/common/utility/Logger$1;)V

    sput-object v0, Lcom/bytedance/common/utility/Logger$a$a;->a:Lcom/bytedance/common/utility/Logger$a;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/common/utility/Logger$a;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/Logger$a$a;->a:Lcom/bytedance/common/utility/Logger$a;

    return-object v0
.end method
