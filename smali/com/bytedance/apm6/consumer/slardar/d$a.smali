.class Lcom/bytedance/apm6/consumer/slardar/d$a;
.super Ljava/lang/Object;
.source "LogReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/consumer/slardar/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm6/consumer/slardar/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/d;

    invoke-direct {v0}, Lcom/bytedance/apm6/consumer/slardar/d;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/d$a;->a:Lcom/bytedance/apm6/consumer/slardar/d;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm6/consumer/slardar/d;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/d$a;->a:Lcom/bytedance/apm6/consumer/slardar/d;

    return-object v0
.end method
