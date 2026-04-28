.class final enum Lcom/bytedance/apm6/consumer/slardar/send/b$b;
.super Ljava/lang/Enum;
.source "DropDataMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/consumer/slardar/send/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/apm6/consumer/slardar/send/b$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum FULL_DISK:Lcom/bytedance/apm6/consumer/slardar/send/b$b;

.field public static final enum SERVER_DROP:Lcom/bytedance/apm6/consumer/slardar/send/b$b;

.field private static final synthetic b:[Lcom/bytedance/apm6/consumer/slardar/send/b$b;


# instance fields
.field private a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    const-string v1, "server drop message"

    const-string v2, "SERVER_DROP"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/bytedance/apm6/consumer/slardar/send/b$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->SERVER_DROP:Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    const-string v2, "disk is full"

    const-string v4, "FULL_DISK"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/bytedance/apm6/consumer/slardar/send/b$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->FULL_DISK:Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->b:[Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->a:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/apm6/consumer/slardar/send/b$b;
    .locals 1

    const-class v0, Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/apm6/consumer/slardar/send/b$b;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->b:[Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    invoke-virtual {v0}, [Lcom/bytedance/apm6/consumer/slardar/send/b$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->a:Ljava/lang/String;

    return-object v0
.end method
