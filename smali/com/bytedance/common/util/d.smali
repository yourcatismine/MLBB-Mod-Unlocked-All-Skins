.class public Lcom/bytedance/common/util/d;
.super Ljava/lang/Object;
.source "IceCreamSandwichV14Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/d$b;,
        Lcom/bytedance/common/util/d$a;
    }
.end annotation


# static fields
.field public static final FONT_SIZE_BIG:I = 0x3

.field public static final FONT_SIZE_LARGE:I = 0x4

.field public static final FONT_SIZE_NORMAL:I = 0x2

.field public static final FONT_SIZE_SMALL:I = 0x1

.field public static final UIOPTION_SPLIT_ACTION_BAR_WHEN_NARROW:I = 0x1

.field static final a:Lcom/bytedance/common/util/d$a;

.field private static final b:I = 0x64

.field private static final c:I = 0x4b

.field private static final d:I = 0x7d

.field private static final e:I = 0x96


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/common/util/d$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/util/d$b;-><init>(Lcom/bytedance/common/util/d$1;)V

    sput-object v0, Lcom/bytedance/common/util/d;->a:Lcom/bytedance/common/util/d$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setUiOptions(Landroid/view/Window;I)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/d;->a:Lcom/bytedance/common/util/d$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/d$a;->setUiOptions(Landroid/view/Window;I)V

    return-void
.end method

.method public static setUiOptions(Landroid/view/Window;II)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/d;->a:Lcom/bytedance/common/util/d$a;

    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/common/util/d$a;->setUiOptions(Landroid/view/Window;II)V

    return-void
.end method

.method public static setWebViewTextSize(Landroid/webkit/WebView;I)V
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/d;->a:Lcom/bytedance/common/util/d$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/util/d$a;->setWebViewTextSize(Landroid/webkit/WebView;I)V

    return-void
.end method
