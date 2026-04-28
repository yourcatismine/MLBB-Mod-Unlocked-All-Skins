.class Lcom/bytedance/apm6/consumer/slardar/header/c$a;
.super Ljava/lang/Object;
.source "HeaderStoreManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/consumer/slardar/header/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm6/consumer/slardar/header/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/header/c;

    invoke-direct {v0}, Lcom/bytedance/apm6/consumer/slardar/header/c;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/header/c$a;->a:Lcom/bytedance/apm6/consumer/slardar/header/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm6/consumer/slardar/header/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/header/c$a;->a:Lcom/bytedance/apm6/consumer/slardar/header/c;

    return-object v0
.end method
