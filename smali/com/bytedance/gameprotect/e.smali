.class public Lcom/bytedance/gameprotect/e;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gameprotect/e$b;
    }
.end annotation


# instance fields
.field private final a:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/gameprotect/d;->a()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/e;->a:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/gameprotect/e$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gameprotect/e;-><init>()V

    return-void
.end method

.method public static a()Lcom/bytedance/gameprotect/e;
    .locals 1

    invoke-static {}, Lcom/bytedance/gameprotect/e$b;->a()Lcom/bytedance/gameprotect/e;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/gameprotect/e;->a:Z

    return v0
.end method
