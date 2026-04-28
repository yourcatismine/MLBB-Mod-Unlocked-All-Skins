.class public Lcom/bytedance/common/utility/persistent/b;
.super Ljava/lang/Object;
.source "SharedPrefsEditorCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/utility/persistent/b$c;,
        Lcom/bytedance/common/utility/persistent/b$a;,
        Lcom/bytedance/common/utility/persistent/b$b;
    }
.end annotation


# static fields
.field static final a:Lcom/bytedance/common/utility/persistent/b$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/common/utility/persistent/b$c;

    invoke-direct {v0}, Lcom/bytedance/common/utility/persistent/b$c;-><init>()V

    sput-object v0, Lcom/bytedance/common/utility/persistent/b;->a:Lcom/bytedance/common/utility/persistent/b$b;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/SharedPreferences$Editor;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/common/utility/persistent/b;->a:Lcom/bytedance/common/utility/persistent/b$b;

    invoke-interface {v0, p0}, Lcom/bytedance/common/utility/persistent/b$b;->apply(Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method
