.class public Lcom/bytedance/common/utility/android/b;
.super Ljava/lang/Object;
.source "ClipboardCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/utility/android/b$c;,
        Lcom/bytedance/common/utility/android/b$a;,
        Lcom/bytedance/common/utility/android/b$b;
    }
.end annotation


# static fields
.field private static final a:Lcom/bytedance/common/utility/android/b$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/common/utility/android/b$c;

    invoke-direct {v0}, Lcom/bytedance/common/utility/android/b$c;-><init>()V

    sput-object v0, Lcom/bytedance/common/utility/android/b;->a:Lcom/bytedance/common/utility/android/b$b;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setText(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    sget-object v0, Lcom/bytedance/common/utility/android/b;->a:Lcom/bytedance/common/utility/android/b$b;

    invoke-interface {v0, p0, p1, p2}, Lcom/bytedance/common/utility/android/b$b;->setText(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
