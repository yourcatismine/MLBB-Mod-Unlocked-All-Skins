.class Lcom/bytedance/apm/a$a;
.super Ljava/lang/Object;
.source "Apm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/a;-><init>(Lcom/bytedance/apm/a$1;)V

    sput-object v0, Lcom/bytedance/apm/a$a;->a:Lcom/bytedance/apm/a;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm/a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/a$a;->a:Lcom/bytedance/apm/a;

    return-object v0
.end method
