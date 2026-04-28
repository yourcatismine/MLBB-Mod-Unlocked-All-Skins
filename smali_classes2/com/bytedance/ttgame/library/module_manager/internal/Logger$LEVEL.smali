.class public final enum Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;
.super Ljava/lang/Enum;
.source "Logger.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/library/module_manager/internal/Logger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LEVEL"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u000f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;",
        "",
        "value",
        "",
        "(Ljava/lang/String;II)V",
        "getValue",
        "()I",
        "VERBOSE",
        "INFO",
        "IMPORTANT",
        "NONE",
        "module_manager_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

.field public static final enum IMPORTANT:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

.field public static final enum INFO:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

.field public static final enum NONE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

.field public static final enum VERBOSE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    new-instance v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    const-string v2, "VERBOSE"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->VERBOSE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    aput-object v1, v0, v3

    new-instance v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    const-string v2, "INFO"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->INFO:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    aput-object v1, v0, v3

    new-instance v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    const-string v2, "IMPORTANT"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3, v3}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->IMPORTANT:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    aput-object v1, v0, v3

    new-instance v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    const-string v2, "NONE"

    const v3, 0x7fffffff

    const/4 v4, 0x3

    invoke-direct {v1, v2, v4, v3}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->NONE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    aput-object v1, v0, v4

    sput-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->$VALUES:[Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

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

    iput p3, p0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;
    .locals 1

    const-class v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;
    .locals 1

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->$VALUES:[Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    invoke-virtual {v0}, [Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .locals 1

    iget v0, p0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger$LEVEL;->value:I

    return v0
.end method
