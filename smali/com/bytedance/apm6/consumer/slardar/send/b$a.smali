.class final Lcom/bytedance/apm6/consumer/slardar/send/b$a;
.super Ljava/lang/Object;
.source "DropDataMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/consumer/slardar/send/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm6/consumer/slardar/send/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/send/b;

    invoke-direct {v0}, Lcom/bytedance/apm6/consumer/slardar/send/b;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/send/b$a;->a:Lcom/bytedance/apm6/consumer/slardar/send/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm6/consumer/slardar/send/b;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/b$a;->a:Lcom/bytedance/apm6/consumer/slardar/send/b;

    return-object v0
.end method
