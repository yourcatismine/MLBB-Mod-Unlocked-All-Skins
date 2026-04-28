.class public Lcom/bytedance/apm/util/u;
.super Ljava/lang/Object;
.source "ObjectsCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/util/u$a;
    }
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm/util/u$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/util/u$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/util/u$a;-><init>(Lcom/bytedance/apm/util/u$1;)V

    sput-object v0, Lcom/bytedance/apm/util/u;->a:Lcom/bytedance/apm/util/u$a;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/util/u;->a:Lcom/bytedance/apm/util/u$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/util/u$a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
