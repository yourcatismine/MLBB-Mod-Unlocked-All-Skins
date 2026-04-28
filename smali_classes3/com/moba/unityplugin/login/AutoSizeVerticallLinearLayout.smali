.class public Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;
.super Landroid/widget/LinearLayout;
.source "AutoSizeVerticallLinearLayout.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ASHLinearLayout"


# instance fields
.field private activity:Landroid/app/Activity;

.field private contentView:Landroid/view/ViewGroup;

.field private ratio:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->ratio:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->ratio:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->ratio:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->ratio:F

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->contentView:Landroid/view/ViewGroup;

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->activity:Landroid/app/Activity;

    if-eqz p1, :cond_0

    const p2, 0x1020002

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->contentView:Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->contentView:Landroid/view/ViewGroup;

    if-nez p1, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "ASHLinearLayout"

    const-string p2, "onMeasure, \u5728View attach \u5230\u754c\u9762\u65f6\u9700\u8981\u8c03\u7528 setActivity "

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    iget p2, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->ratio:F

    const/4 v0, 0x0

    cmpl-float p2, p2, v0

    if-nez p2, :cond_4

    return-void

    :cond_4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p1

    int-to-float p1, p1

    iget p2, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->ratio:F

    mul-float p1, p1, p2

    float-to-int p1, p1

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->setMeasuredDimension(II)V

    return-void
.end method

.method public setActivity(Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->activity:Landroid/app/Activity;

    return-void
.end method

.method public setRatio(F)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/login/AutoSizeVerticallLinearLayout;->ratio:F

    return-void
.end method
