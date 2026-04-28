.class public Lcom/moba/widget/WidgetWorker;
.super Landroidx/work/Worker;
.source "WidgetWorker.java"


# static fields
.field private static final IMAGE_SIZE:I = 0x200

.field private static final TAG:Ljava/lang/String; = "WidgetWorker"

.field private static b_isWorkerInit:Z

.field private static imageUrls:[Ljava/lang/String;

.field private static lastLayoutId:I

.field private static lastWidgetId:I

.field private static textContents:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/moba/widget/WidgetWorker;->imageUrls:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/moba/widget/WidgetWorker;->textContents:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroidx/work/Worker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method

.method private static GetWidgetLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)I
    .locals 3

    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object p0

    const-string p1, "appWidgetMinWidth"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    const-string v0, "appWidgetMinHeight"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    sget v0, Lcom/moba/widget/R$layout;->promote_app_widget_normal:I

    if-eqz p1, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p3, 0xc8

    if-le p1, p3, :cond_1

    if-le p0, p3, :cond_1

    sget p3, Lcom/moba/widget/R$layout;->promote_app_widget_large:I

    goto :goto_1

    :cond_1
    if-le p1, p3, :cond_2

    const/16 p3, 0x64

    if-le p0, p3, :cond_2

    sget p3, Lcom/moba/widget/R$layout;->promote_app_widget_normal:I

    goto :goto_1

    :cond_2
    sget p3, Lcom/moba/widget/R$layout;->promote_app_widget_small:I

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    if-ne p3, v0, :cond_4

    sget p3, Lcom/moba/widget/R$layout;->promote_app_widget_small:I

    goto :goto_1

    :cond_4
    const/4 v0, 0x3

    if-ne p3, v0, :cond_5

    sget p3, Lcom/moba/widget/R$layout;->promote_app_widget_large:I

    goto :goto_1

    :cond_5
    sget p3, Lcom/moba/widget/R$layout;->promote_app_widget_normal:I

    :goto_1
    invoke-static {}, Lcom/moba/widget/WidgetUtils;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/moba/widget/WidgetWorker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GetWidgetLayout layoutId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", appWidgetId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", minWidth: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", minHeight: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return p3
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/widget/WidgetWorker;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/widget/WidgetWorker;->updateWidgets(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public static cancelWork(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/moba/widget/WidgetWorker;->tryInitWorker(Landroid/content/Context;)V

    sget-boolean v0, Lcom/moba/widget/WidgetWorker;->b_isWorkerInit:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object p0

    const-string v0, "WidgetUpdateWork"

    invoke-virtual {p0, v0}, Landroidx/work/WorkManager;->cancelUniqueWork(Ljava/lang/String;)Landroidx/work/Operation;

    :cond_0
    return-void
.end method

.method public static enqueueWork(Landroid/content/Context;)V
    .locals 6

    invoke-static {p0}, Lcom/moba/widget/WidgetWorker;->tryInitWorker(Landroid/content/Context;)V

    sget-boolean v0, Lcom/moba/widget/WidgetWorker;->b_isWorkerInit:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object p0

    sget-object v0, Landroidx/work/ExistingPeriodicWorkPolicy;->KEEP:Landroidx/work/ExistingPeriodicWorkPolicy;

    new-instance v1, Landroidx/work/PeriodicWorkRequest$Builder;

    const-wide/16 v2, 0xf

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-class v5, Lcom/moba/widget/WidgetWorker;

    invoke-direct {v1, v5, v2, v3, v4}, Landroidx/work/PeriodicWorkRequest$Builder;-><init>(Ljava/lang/Class;JLjava/util/concurrent/TimeUnit;)V

    invoke-virtual {v1}, Landroidx/work/PeriodicWorkRequest$Builder;->build()Landroidx/work/WorkRequest;

    move-result-object v1

    check-cast v1, Landroidx/work/PeriodicWorkRequest;

    const-string v2, "WidgetUpdateWork"

    invoke-virtual {p0, v2, v0, v1}, Landroidx/work/WorkManager;->enqueueUniquePeriodicWork(Ljava/lang/String;Landroidx/work/ExistingPeriodicWorkPolicy;Landroidx/work/PeriodicWorkRequest;)Landroidx/work/Operation;

    :cond_0
    return-void
.end method

.method private static getContentText(Landroid/content/Context;I)Ljava/lang/String;
    .locals 3

    invoke-static {p1}, Lcom/moba/widget/WidgetWorker;->getWidgetIndex(I)I

    move-result v0

    sget-object v1, Lcom/moba/widget/WidgetWorker;->textContents:[Ljava/lang/String;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-static {p1}, Lcom/moba/widget/WidgetWorker;->getWidgetType(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "widget_text_content_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-static {p0, p1, v1}, Lcom/moba/widget/WidgetUtils;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/widget/WidgetWorker;->textContents:[Ljava/lang/String;

    aput-object p0, p1, v0

    return-object p0
.end method

.method private static getImageUrl(Landroid/content/Context;I)Ljava/lang/String;
    .locals 3

    invoke-static {p1}, Lcom/moba/widget/WidgetWorker;->getWidgetIndex(I)I

    move-result v0

    sget-object v1, Lcom/moba/widget/WidgetWorker;->imageUrls:[Ljava/lang/String;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-static {p1}, Lcom/moba/widget/WidgetWorker;->getWidgetType(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "widget_image_url_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-static {p0, p1, v1}, Lcom/moba/widget/WidgetUtils;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/widget/WidgetWorker;->imageUrls:[Ljava/lang/String;

    aput-object p0, p1, v0

    return-object p0
.end method

.method private static getRecordData(Ljava/util/List;Ljava/lang/String;)Lcom/moba/widget/data/RecordData;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moba/widget/data/Record;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/moba/widget/data/RecordData;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moba/widget/data/Record;

    invoke-virtual {v0}, Lcom/moba/widget/data/Record;->getData()Lcom/moba/widget/data/RecordData;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/moba/widget/data/Record;->getData()Lcom/moba/widget/data/RecordData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/widget/data/RecordData;->getSize()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/moba/widget/data/Record;->getData()Lcom/moba/widget/data/RecordData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/widget/data/RecordData;->getSize()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/moba/widget/data/Record;->getData()Lcom/moba/widget/data/RecordData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/widget/data/RecordData;->getBackground()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/moba/widget/data/Record;->getData()Lcom/moba/widget/data/RecordData;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getWidgetIndex(I)I
    .locals 1

    sget v0, Lcom/moba/widget/R$layout;->promote_app_widget_large:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    sget v0, Lcom/moba/widget/R$layout;->promote_app_widget_small:I

    if-ne p0, v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static getWidgetType(I)Ljava/lang/String;
    .locals 1

    sget v0, Lcom/moba/widget/R$layout;->promote_app_widget_large:I

    if-ne p0, v0, :cond_0

    const-string p0, "4*4"

    return-object p0

    :cond_0
    sget v0, Lcom/moba/widget/R$layout;->promote_app_widget_small:I

    if-ne p0, v0, :cond_1

    const-string p0, "2*2"

    return-object p0

    :cond_1
    const-string p0, "2*4"

    return-object p0
.end method

.method public static restartWork(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/moba/widget/WidgetWorker;->cancelWork(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/moba/widget/WidgetWorker;->enqueueWork(Landroid/content/Context;)V

    return-void
.end method

.method private static setupWidgetData(Landroid/content/Context;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moba/widget/data/Record;",
            ">;)V"
        }
    .end annotation

    const-string v0, "2*4"

    const-string v1, "4*4"

    const-string v2, "2*2"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    aget-object v2, v0, v1

    invoke-static {p1, v2}, Lcom/moba/widget/WidgetWorker;->getRecordData(Ljava/util/List;Ljava/lang/String;)Lcom/moba/widget/data/RecordData;

    move-result-object v2

    if-eqz v2, :cond_1

    sget-object v3, Lcom/moba/widget/WidgetWorker;->imageUrls:[Ljava/lang/String;

    invoke-virtual {v2}, Lcom/moba/widget/data/RecordData;->getBackground()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    sget-object v3, Lcom/moba/widget/WidgetWorker;->textContents:[Ljava/lang/String;

    invoke-virtual {v2}, Lcom/moba/widget/data/RecordData;->getTitle_1()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {}, Lcom/moba/widget/WidgetUtils;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v3, Lcom/moba/widget/WidgetWorker;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "setImageUrl, widget_image_url_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v0, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/moba/widget/data/RecordData;->getBackground()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "setText, widget_text_content_"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v6, v0, v1

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/moba/widget/data/RecordData;->getTitle_1()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "widget_image_url_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/moba/widget/data/RecordData;->getBackground()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {p0, v3, v4, v5}, Lcom/moba/widget/WidgetUtils;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "widget_text_content_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/moba/widget/data/RecordData;->getTitle_1()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v3, v2, v5}, Lcom/moba/widget/WidgetUtils;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method public static tryInitWorker(Landroid/content/Context;)V
    .locals 3

    sget-boolean v0, Lcom/moba/widget/WidgetWorker;->b_isWorkerInit:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    sput-boolean v0, Lcom/moba/widget/WidgetWorker;->b_isWorkerInit:Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    sput-boolean v1, Lcom/moba/widget/WidgetWorker;->b_isWorkerInit:Z

    :goto_0
    sget-boolean v1, Lcom/moba/widget/WidgetWorker;->b_isWorkerInit:Z

    if-nez v1, :cond_1

    :try_start_1
    new-instance v1, Landroidx/work/Configuration$Builder;

    invoke-direct {v1}, Landroidx/work/Configuration$Builder;-><init>()V

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroidx/work/Configuration$Builder;->setMinimumLoggingLevel(I)Landroidx/work/Configuration$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/work/Configuration$Builder;->build()Landroidx/work/Configuration;

    move-result-object v1

    invoke-static {p0, v1}, Landroidx/work/WorkManager;->initialize(Landroid/content/Context;Landroidx/work/Configuration;)V

    sput-boolean v0, Lcom/moba/widget/WidgetWorker;->b_isWorkerInit:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/widget/WidgetUtils;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moba/widget/WidgetWorker;->TAG:Ljava/lang/String;

    const-string v1, "WorkManager \u672a\u521d\u59cb\u5316"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public static updateLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)V
    .locals 6

    invoke-static {p0, p1, p2, p3}, Lcom/moba/widget/WidgetWorker;->GetWidgetLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)I

    move-result v4

    invoke-static {}, Lcom/moba/widget/WidgetUtils;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/moba/widget/WidgetWorker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "updateLayout targetLayoutId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", appWidgetId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget p1, Lcom/moba/widget/WidgetWorker;->lastLayoutId:I

    if-ne v4, p1, :cond_1

    sget p1, Lcom/moba/widget/WidgetWorker;->lastWidgetId:I

    if-ne p2, p1, :cond_1

    return-void

    :cond_1
    sput p2, Lcom/moba/widget/WidgetWorker;->lastWidgetId:I

    invoke-static {p0, v4}, Lcom/moba/widget/WidgetWorker;->getImageUrl(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v4}, Lcom/moba/widget/WidgetWorker;->getContentText(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    move-object v0, p0

    move v3, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/moba/widget/WidgetWorker;->updateWidget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;III)V

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lcom/moba/widget/WidgetWorker;->restartWork(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private updateRemoteConfig(Landroid/content/Context;)V
    .locals 4

    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    const-string v1, "application/json; charset=utf-8;"

    invoke-static {v1}, Lokhttp3/MediaType;->get(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v1

    const-string/jumbo v2, "{\n\"fields\": [\n\"data\"\n]\n}"

    invoke-static {v2, v1}, Lokhttp3/RequestBody;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v1

    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    invoke-static {}, Lcom/moba/widget/WidgetUtils;->getConfigURL()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v1

    const-string v2, "X-Lang"

    invoke-static {p1}, Lcom/moba/widget/WidgetUtils;->getLanguageId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    new-instance v1, Lcom/moba/widget/WidgetWorker$1;

    invoke-direct {v1, p0, p1}, Lcom/moba/widget/WidgetWorker$1;-><init>(Lcom/moba/widget/WidgetWorker;Landroid/content/Context;)V

    invoke-interface {v0, v1}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method

.method private static updateWidget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 7

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, p4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-static {p0}, Lcom/moba/widget/ImageUtils;->getMaxWidgetMemoryAllowedSizeInBytes(Landroid/content/Context;)I

    move-result p4

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v4, 0x1

    invoke-static {v2, v3, p4, v4}, Lcom/moba/widget/ImageUtils;->getMaxPossibleImageSize(DII)Lcom/moba/widget/ImageUtils$Size;

    move-result-object p4

    invoke-virtual {p4}, Lcom/moba/widget/ImageUtils$Size;->getWidth()I

    move-result p4

    const/16 v2, 0x200

    invoke-static {p4, v2}, Ljava/lang/Math;->min(II)I

    move-result p4

    new-instance v2, Lcom/bumptech/glide/request/target/AppWidgetTarget;

    sget v3, Lcom/moba/widget/R$id;->image_test:I

    new-array v5, v4, [I

    const/4 v6, 0x0

    aput p3, v5, v6

    invoke-direct {v2, p0, v3, v1, v5}, Lcom/bumptech/glide/request/target/AppWidgetTarget;-><init>(Landroid/content/Context;ILandroid/widget/RemoteViews;[I)V

    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    invoke-virtual {p1, p4, p4}, Lcom/bumptech/glide/RequestBuilder;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/RequestBuilder;

    sget-object p4, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    invoke-virtual {p1, p4}, Lcom/bumptech/glide/RequestBuilder;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/RequestBuilder;

    invoke-virtual {p1, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    if-ne p5, v4, :cond_1

    const-class p4, Lcom/moba/widget/widget/PromoteAppWidgetSmall;

    invoke-virtual {p1, p0, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    const/4 p4, 0x3

    if-ne p5, p4, :cond_2

    const-class p4, Lcom/moba/widget/widget/PromoteAppWidgetLarge;

    invoke-virtual {p1, p0, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :goto_0

    :cond_2
    const-class p4, Lcom/moba/widget/widget/PromoteAppWidget;

    invoke-virtual {p1, p0, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    :goto_0
    const-string p4, "com.mobile.legends.widget.ACTION_CLICK"

    invoke-virtual {p1, p4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p5, 0x1f

    if-lt p4, p5, :cond_3

    const/high16 p4, 0x2000000

    invoke-static {p0, v6, p1, p4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    goto :goto_1

    :cond_3
    const/high16 p4, 0x44000000    # 512.0f

    invoke-static {p0, v6, p1, p4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    :goto_1
    sget p1, Lcom/moba/widget/R$id;->image_test:I

    invoke-virtual {v1, p1, p0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    sget p0, Lcom/moba/widget/R$id;->appwidget_text:I

    invoke-virtual {v1, p0, p2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    invoke-virtual {v0, p3, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private static updateWidgets(Landroid/content/Context;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moba/widget/data/Record;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/moba/widget/widget/PromoteAppWidget;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    invoke-static {p0, p1}, Lcom/moba/widget/WidgetWorker;->setupWidgetData(Landroid/content/Context;Ljava/util/List;)V

    array-length p1, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_1

    aget v7, v1, v3

    const/4 v4, 0x2

    invoke-static {p0, v0, v7, v4}, Lcom/moba/widget/WidgetWorker;->GetWidgetLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)I

    move-result v8

    invoke-static {p0, v8}, Lcom/moba/widget/WidgetWorker;->getImageUrl(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v8}, Lcom/moba/widget/WidgetWorker;->getContentText(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x2

    move-object v4, p0

    invoke-static/range {v4 .. v9}, Lcom/moba/widget/WidgetWorker;->updateWidget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;III)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Landroid/content/ComponentName;

    const-class v1, Lcom/moba/widget/widget/PromoteAppWidgetLarge;

    invoke-direct {p1, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object p1

    array-length v1, p1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_2

    aget v7, p1, v3

    const/4 v4, 0x3

    invoke-static {p0, v0, v7, v4}, Lcom/moba/widget/WidgetWorker;->GetWidgetLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)I

    move-result v8

    invoke-static {p0, v8}, Lcom/moba/widget/WidgetWorker;->getImageUrl(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v8}, Lcom/moba/widget/WidgetWorker;->getContentText(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x3

    move-object v4, p0

    invoke-static/range {v4 .. v9}, Lcom/moba/widget/WidgetWorker;->updateWidget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;III)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    new-instance p1, Landroid/content/ComponentName;

    const-class v1, Lcom/moba/widget/widget/PromoteAppWidgetSmall;

    invoke-direct {p1, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object p1

    array-length v1, p1

    :goto_2
    if-ge v2, v1, :cond_3

    aget v6, p1, v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v6, v3}, Lcom/moba/widget/WidgetWorker;->GetWidgetLayout(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;II)I

    move-result v7

    invoke-static {p0, v7}, Lcom/moba/widget/WidgetWorker;->getImageUrl(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v7}, Lcom/moba/widget/WidgetWorker;->getContentText(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x1

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/moba/widget/WidgetWorker;->updateWidget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method


# virtual methods
.method public doWork()Landroidx/work/ListenableWorker$Result;
    .locals 1

    invoke-virtual {p0}, Lcom/moba/widget/WidgetWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moba/widget/WidgetWorker;->updateRemoteConfig(Landroid/content/Context;)V

    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0
.end method
