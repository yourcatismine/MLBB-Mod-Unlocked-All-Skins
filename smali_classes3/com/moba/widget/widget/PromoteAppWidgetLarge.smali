.class public Lcom/moba/widget/widget/PromoteAppWidgetLarge;
.super Lcom/moba/widget/widget/PromoteAppWidget;
.source "PromoteAppWidgetLarge.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PromoteAppWidgetLarge"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/moba/widget/widget/PromoteAppWidget;-><init>()V

    return-void
.end method


# virtual methods
.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .locals 1

    const-string p4, "PromoteAppWidgetLarge"

    const-string v0, "onAppWidgetOptionsChanged"

    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p4, 0x3

    invoke-static {p1, p2, p3, p4}, Lcom/moba/widget/WidgetWorker;->updateLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)V

    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 5

    array-length v0, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p3, v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onUpdate, "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PromoteAppWidgetLarge"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x3

    invoke-static {p1, p2, v2, v3}, Lcom/moba/widget/WidgetWorker;->updateLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
