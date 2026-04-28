.class public final enum Lcom/bytedance/realx/base/RXLogging$Severity;
.super Ljava/lang/Enum;
.source "RXLogging.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/realx/base/RXLogging;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Severity"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/realx/base/RXLogging$Severity;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedance/realx/base/RXLogging$Severity;

.field public static final enum LS_DEBUG:Lcom/bytedance/realx/base/RXLogging$Severity;

.field public static final enum LS_ERROR:Lcom/bytedance/realx/base/RXLogging$Severity;

.field public static final enum LS_INFO:Lcom/bytedance/realx/base/RXLogging$Severity;

.field public static final enum LS_NONE:Lcom/bytedance/realx/base/RXLogging$Severity;

.field public static final enum LS_TRACE:Lcom/bytedance/realx/base/RXLogging$Severity;

.field public static final enum LS_WARNING:Lcom/bytedance/realx/base/RXLogging$Severity;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/bytedance/realx/base/RXLogging$Severity;

    const-string v1, "LS_DEBUG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/realx/base/RXLogging$Severity;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_DEBUG:Lcom/bytedance/realx/base/RXLogging$Severity;

    new-instance v1, Lcom/bytedance/realx/base/RXLogging$Severity;

    const-string v3, "LS_TRACE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/realx/base/RXLogging$Severity;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_TRACE:Lcom/bytedance/realx/base/RXLogging$Severity;

    new-instance v3, Lcom/bytedance/realx/base/RXLogging$Severity;

    const-string v5, "LS_INFO"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/realx/base/RXLogging$Severity;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_INFO:Lcom/bytedance/realx/base/RXLogging$Severity;

    new-instance v5, Lcom/bytedance/realx/base/RXLogging$Severity;

    const-string v7, "LS_WARNING"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/bytedance/realx/base/RXLogging$Severity;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_WARNING:Lcom/bytedance/realx/base/RXLogging$Severity;

    new-instance v7, Lcom/bytedance/realx/base/RXLogging$Severity;

    const-string v9, "LS_ERROR"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/bytedance/realx/base/RXLogging$Severity;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_ERROR:Lcom/bytedance/realx/base/RXLogging$Severity;

    new-instance v9, Lcom/bytedance/realx/base/RXLogging$Severity;

    const-string v11, "LS_NONE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/bytedance/realx/base/RXLogging$Severity;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_NONE:Lcom/bytedance/realx/base/RXLogging$Severity;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/bytedance/realx/base/RXLogging$Severity;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/bytedance/realx/base/RXLogging$Severity;->$VALUES:[Lcom/bytedance/realx/base/RXLogging$Severity;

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

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/realx/base/RXLogging$Severity;
    .locals 1

    const-class v0, Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/realx/base/RXLogging$Severity;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/realx/base/RXLogging$Severity;
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->$VALUES:[Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-virtual {v0}, [Lcom/bytedance/realx/base/RXLogging$Severity;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/realx/base/RXLogging$Severity;

    return-object v0
.end method
