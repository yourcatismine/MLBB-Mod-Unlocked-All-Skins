.class final Lcom/bytedance/gameprotect/e$b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/gameprotect/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/gameprotect/e;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/gameprotect/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/gameprotect/e;-><init>(Lcom/bytedance/gameprotect/e$a;)V

    sput-object v0, Lcom/bytedance/gameprotect/e$b;->a:Lcom/bytedance/gameprotect/e;

    return-void
.end method

.method static synthetic a()Lcom/bytedance/gameprotect/e;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/e$b;->a:Lcom/bytedance/gameprotect/e;

    return-object v0
.end method
