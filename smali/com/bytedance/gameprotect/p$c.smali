.class final enum Lcom/bytedance/gameprotect/p$c;
.super Ljava/lang/Enum;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/gameprotect/p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/gameprotect/p$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/bytedance/gameprotect/p$c;

.field private static final synthetic c:[Lcom/bytedance/gameprotect/p$c;


# instance fields
.field private final a:Lcom/bytedance/gameprotect/p;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/bytedance/gameprotect/p$c;

    const-string v1, "INSTANCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/gameprotect/p$c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/gameprotect/p$c;->b:Lcom/bytedance/gameprotect/p$c;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/bytedance/gameprotect/p$c;

    aput-object v0, v1, v2

    sput-object v1, Lcom/bytedance/gameprotect/p$c;->c:[Lcom/bytedance/gameprotect/p$c;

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

    new-instance p1, Lcom/bytedance/gameprotect/p;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/bytedance/gameprotect/p;-><init>(Lcom/bytedance/gameprotect/p$a;)V

    iput-object p1, p0, Lcom/bytedance/gameprotect/p$c;->a:Lcom/bytedance/gameprotect/p;

    return-void
.end method

.method private a()Lcom/bytedance/gameprotect/p;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/gameprotect/p$c;->a:Lcom/bytedance/gameprotect/p;

    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/gameprotect/p$c;)Lcom/bytedance/gameprotect/p;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gameprotect/p$c;->a()Lcom/bytedance/gameprotect/p;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/gameprotect/p$c;
    .locals 1

    const-class v0, Lcom/bytedance/gameprotect/p$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/gameprotect/p$c;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/gameprotect/p$c;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/p$c;->c:[Lcom/bytedance/gameprotect/p$c;

    invoke-virtual {v0}, [Lcom/bytedance/gameprotect/p$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/gameprotect/p$c;

    return-object v0
.end method
