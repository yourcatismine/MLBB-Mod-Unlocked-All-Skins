.class final enum Lcom/bytedance/gameprotect/t$d;
.super Ljava/lang/Enum;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/gameprotect/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/gameprotect/t$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/bytedance/gameprotect/t$d;

.field private static final synthetic c:[Lcom/bytedance/gameprotect/t$d;


# instance fields
.field private final a:Lcom/bytedance/gameprotect/t;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/bytedance/gameprotect/t$d;

    const-string v1, "INSTANCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/gameprotect/t$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/gameprotect/t$d;->b:Lcom/bytedance/gameprotect/t$d;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/bytedance/gameprotect/t$d;

    aput-object v0, v1, v2

    sput-object v1, Lcom/bytedance/gameprotect/t$d;->c:[Lcom/bytedance/gameprotect/t$d;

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

    new-instance p1, Lcom/bytedance/gameprotect/t;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/bytedance/gameprotect/t;-><init>(Lcom/bytedance/gameprotect/t$a;)V

    iput-object p1, p0, Lcom/bytedance/gameprotect/t$d;->a:Lcom/bytedance/gameprotect/t;

    return-void
.end method

.method private a()Lcom/bytedance/gameprotect/t;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/gameprotect/t$d;->a:Lcom/bytedance/gameprotect/t;

    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/gameprotect/t$d;)Lcom/bytedance/gameprotect/t;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gameprotect/t$d;->a()Lcom/bytedance/gameprotect/t;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/gameprotect/t$d;
    .locals 1

    const-class v0, Lcom/bytedance/gameprotect/t$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/gameprotect/t$d;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/gameprotect/t$d;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/t$d;->c:[Lcom/bytedance/gameprotect/t$d;

    invoke-virtual {v0}, [Lcom/bytedance/gameprotect/t$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/gameprotect/t$d;

    return-object v0
.end method
