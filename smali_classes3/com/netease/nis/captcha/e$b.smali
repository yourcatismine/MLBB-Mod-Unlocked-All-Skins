.class Lcom/netease/nis/captcha/e$b;
.super Ljava/lang/Object;
.source "CrashHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/netease/nis/captcha/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/netease/nis/captcha/e;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/netease/nis/captcha/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/netease/nis/captcha/e;-><init>(Lcom/netease/nis/captcha/e$a;)V

    sput-object v0, Lcom/netease/nis/captcha/e$b;->a:Lcom/netease/nis/captcha/e;

    return-void
.end method

.method static synthetic a()Lcom/netease/nis/captcha/e;
    .locals 1

    sget-object v0, Lcom/netease/nis/captcha/e$b;->a:Lcom/netease/nis/captcha/e;

    return-object v0
.end method
