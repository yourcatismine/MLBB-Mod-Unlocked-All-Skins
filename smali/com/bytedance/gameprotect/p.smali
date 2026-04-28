.class public Lcom/bytedance/gameprotect/p;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gameprotect/p$c;,
        Lcom/bytedance/gameprotect/p$b;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    new-instance v0, Lcom/bytedance/gameprotect/p$b;

    invoke-direct {v0, p0}, Lcom/bytedance/gameprotect/p$b;-><init>(Lcom/bytedance/gameprotect/p;)V

    invoke-static {v0}, Ltt/g/p/f/n/a0;->a(Ltt/g/p/f/n/z;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/gameprotect/p$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gameprotect/p;-><init>()V

    return-void
.end method

.method public static a()Lcom/bytedance/gameprotect/p;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/p$c;->b:Lcom/bytedance/gameprotect/p$c;

    invoke-static {v0}, Lcom/bytedance/gameprotect/p$c;->a(Lcom/bytedance/gameprotect/p$c;)Lcom/bytedance/gameprotect/p;

    move-result-object v0

    return-object v0
.end method
