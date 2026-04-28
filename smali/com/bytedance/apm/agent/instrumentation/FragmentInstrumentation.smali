.class public Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;
.super Ljava/lang/Object;
.source "FragmentInstrumentation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FragmentInstrumentation"

.field private static sCheckVisibilityStartTime:J

.field private static sFragmentName:Ljava/lang/String;

.field private static sMaxWaitTime:J

.field private static sMethodSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sOnActivityCreatedEnd:J

.field private static sOnActivityCreatedStart:J

.field private static sOnCreateEnd:J

.field private static sOnCreateFragmentName:Ljava/lang/String;

.field private static sOnCreateStart:J

.field private static sOnCreateTime:J

.field private static sOnGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private static sOnResumeEnd:J

.field private static sOnResumeStart:J

.field private static sOnViewCreatedEnd:J

.field private static sOnViewCreatedStart:J

.field private static sRootViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sWaitViewTimeoutRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    sput-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sMethodSet:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sRootViewRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sRootViewRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$100()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sCheckVisibilityStartTime:J

    return-wide v0
.end method

.method static synthetic access$102(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sCheckVisibilityStartTime:J

    return-wide p0
.end method

.method static synthetic access$200()Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    return-object v0
.end method

.method static synthetic access$202(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    .locals 0

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    return-object p0
.end method

.method static synthetic access$300()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sWaitViewTimeoutRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$400()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sMaxWaitTime:J

    return-wide v0
.end method

.method static synthetic access$500()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    return-object v0
.end method

.method static isValid(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static onCreate(Ljava/lang/String;)V
    .locals 4

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateFragmentName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateTime:J

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sMaxWaitTime:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/apm/internal/ApmDelegate;->getApmInitConfig()Lcom/bytedance/apm/config/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/apm/config/c;->getMaxValidPageLoadTimeMs()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sMaxWaitTime:J

    :cond_0
    return-void
.end method

.method public static onHiddenChanged(Landroidx/fragment/app/Fragment;Z)V
    .locals 6

    xor-int/lit8 v0, p1, 0x1

    invoke-static {p0, v0}, Lcom/bytedance/apm/agent/helper/d;->onPageShowHideAction(Ljava/lang/Object;Z)V

    if-nez p1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/trace/mapping/a;->queryViewId(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "fragmentOnHiddenChangedToViewShow"

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->registerOnGlobalLayoutListener(Ljava/lang/String;Landroid/view/View;Ljava/lang/Integer;JLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public static onPause(Landroidx/fragment/app/Fragment;)V
    .locals 1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getUserVisibleHint()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isHidden()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/bytedance/apm/agent/helper/d;->onPageShowHideAction(Ljava/lang/Object;Z)V

    :cond_0
    return-void
.end method

.method public static onResume(Landroidx/fragment/app/Fragment;)V
    .locals 7

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getUserVisibleHint()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isHidden()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, v0}, Lcom/bytedance/apm/agent/helper/d;->onPageShowHideAction(Ljava/lang/Object;Z)V

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateFragmentName:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v1}, Lcom/bytedance/apm/trace/mapping/a;->queryViewId(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v2

    sget-wide v4, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateTime:J

    const-string v6, "fragmentOnCreateToViewShow"

    invoke-static/range {v1 .. v6}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->registerOnGlobalLayoutListener(Ljava/lang/String;Landroid/view/View;Ljava/lang/Integer;JLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public static onTrace(Landroidx/fragment/app/Fragment;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 11

    const-string v0, "onCreate"

    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p3, :cond_0

    sput-object p1, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    goto/16 :goto_1

    :cond_0
    invoke-static {p1}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->isValid(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateEnd:J

    goto/16 :goto_1

    :cond_1
    const-string v1, "onViewCreated"

    invoke-static {v1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_3

    invoke-static {p1}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->isValid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz p3, :cond_2

    sget-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    cmp-long p2, p0, v3

    if-lez p2, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnViewCreatedStart:J

    goto/16 :goto_1

    :cond_2
    sget-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    cmp-long p2, p0, v3

    if-lez p2, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnViewCreatedEnd:J

    goto/16 :goto_1

    :cond_3
    const-string v2, "onActivityCreated"

    invoke-static {v2, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-static {p1}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->isValid(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    if-eqz p3, :cond_4

    sget-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    cmp-long p2, p0, v3

    if-lez p2, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnActivityCreatedStart:J

    goto/16 :goto_1

    :cond_4
    sget-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    cmp-long p2, p0, v3

    if-lez p2, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnActivityCreatedEnd:J

    goto/16 :goto_1

    :cond_5
    const-string v5, "onResume"

    invoke-static {v5, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {p1}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->isValid(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    if-eqz p3, :cond_6

    sget-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    cmp-long p2, p0, v3

    if-lez p2, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnResumeStart:J

    goto/16 :goto_1

    :cond_6
    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    cmp-long p3, v6, v3

    if-lez p3, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnResumeEnd:J

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x1388

    cmp-long p3, v6, v8

    if-gez p3, :cond_9

    :try_start_0
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "begin_time"

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    invoke-virtual {p3, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v6, "end_time"

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnResumeEnd:J

    invoke-virtual {p3, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateEnd:J

    sget-wide v9, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    sub-long/2addr v7, v9

    invoke-virtual {v6, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnViewCreatedEnd:J

    sget-wide v9, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnViewCreatedStart:J

    sub-long/2addr v7, v9

    invoke-virtual {v6, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnActivityCreatedEnd:J

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnActivityCreatedStart:J

    sub-long/2addr v0, v7

    invoke-virtual {v6, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnResumeEnd:J

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnResumeStart:J

    sub-long/2addr v0, v7

    invoke-virtual {v6, v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "fragment_create_to_resume"

    sget-wide v1, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnResumeEnd:J

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    sub-long/2addr v1, v7

    invoke-virtual {v6, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_7

    const-string v0, "attached_activity"

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_7
    const-string p0, "page_type"

    const-string v0, "fragment"

    invoke-virtual {p3, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "is_first"

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sMethodSet:Ljava/util/HashSet;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const/4 v1, 0x1

    goto :goto_0

    :cond_8
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "scene"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sMethodSet:Ljava/util/HashSet;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string p1, "page_load"

    invoke-static {p1, v6, p0, p3}, Lcom/bytedance/apm/agent/monitor/a;->monitorPerformance(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_9
    sput-wide v3, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnCreateStart:J

    const/4 p0, 0x0

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    :cond_a
    :goto_1
    return-void
.end method

.method private static registerOnGlobalLayoutListener(Ljava/lang/String;Landroid/view/View;Ljava/lang/Integer;JLjava/lang/String;)V
    .locals 2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sFragmentName:Ljava/lang/String;

    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sRootViewRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eq p0, p1, :cond_2

    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sRootViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_1
    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sWaitViewTimeoutRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/bytedance/apm/thread/a;->getDefaultMainHandler()Landroid/os/Handler;

    move-result-object p0

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sWaitViewTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sRootViewRef:Ljava/lang/ref/WeakReference;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sCheckVisibilityStartTime:J

    new-instance p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$1;-><init>(Ljava/lang/Integer;JLjava/lang/String;)V

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sOnGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p0, p1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    new-instance p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$2;

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation$2;-><init>()V

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sWaitViewTimeoutRunnable:Ljava/lang/Runnable;

    invoke-static {}, Lcom/bytedance/apm/thread/a;->getDefaultMainHandler()Landroid/os/Handler;

    move-result-object p0

    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sWaitViewTimeoutRunnable:Ljava/lang/Runnable;

    sget-wide p2, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->sMaxWaitTime:J

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public static setUserVisibleHint(Landroidx/fragment/app/Fragment;Z)V
    .locals 6

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isHidden()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/apm/agent/helper/d;->onPageShowHideAction(Ljava/lang/Object;Z)V

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/trace/mapping/a;->queryViewId(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "fragmentUserVisibleToViewShow"

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/agent/instrumentation/FragmentInstrumentation;->registerOnGlobalLayoutListener(Ljava/lang/String;Landroid/view/View;Ljava/lang/Integer;JLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
