.class Lcom/qiniu/pili/droid/crash/a$a;
.super Ljava/lang/Object;
.source "ApplicationStartupProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/crash/a;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/crash/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    invoke-static {}, Lcom/qiniu/pili/droid/crash/f;->f()Lcom/qiniu/pili/droid/crash/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/crash/f;->b()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    new-instance v5, Lcom/qiniu/pili/droid/crash/g;

    invoke-direct {v5, v4}, Lcom/qiniu/pili/droid/crash/g;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v5}, Lcom/qiniu/pili/droid/crash/g;->call()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    const/4 v5, 0x0

    :goto_1
    const/16 v6, 0x1f4

    if-ge v5, v6, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
