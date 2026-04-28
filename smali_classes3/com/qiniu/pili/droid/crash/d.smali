.class Lcom/qiniu/pili/droid/crash/d;
.super Ljava/lang/Object;
.source "CrashReportDataFactory.java"


# instance fields
.field private a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/d;->a:Landroid/content/Context;

    return-void
.end method

.method private c(Lcom/qiniu/pili/droid/crash/i;)V
    .locals 5

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->crash_time:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->phone_model:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-static {}, Lcom/qiniu/pili/droid/crash/k;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->os_platform:Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v1, "android"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->os_version:Lcom/qiniu/pili/droid/crash/ReportField;

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->sdk_version:Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v1, "3.2.0"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->bundle_id:Lcom/qiniu/pili/droid/crash/ReportField;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/d;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->app_name:Lcom/qiniu/pili/droid/crash/ReportField;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/d;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/qiniu/pili/droid/crash/k;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->app_version:Lcom/qiniu/pili/droid/crash/ReportField;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/d;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/qiniu/pili/droid/crash/k;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->device_id:Lcom/qiniu/pili/droid/crash/ReportField;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/d;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/qiniu/pili/droid/crash/k;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->gl_version:Lcom/qiniu/pili/droid/crash/ReportField;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/d;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/qiniu/pili/droid/crash/k;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->crash_version:Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v1, "1.0"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    return-void
.end method


# virtual methods
.method a(Lcom/qiniu/pili/droid/crash/i;)Z
    .locals 6

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/crash/i;->b()Ljava/lang/Throwable;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "com.qiniu.pili.droid.shortvideo"

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/crash/i;->b()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/pili/droid/crash/k;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "Caused by"

    invoke-virtual {v0, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "..."

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->java_stacktrace:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->crash_type:Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v2, "java"

    invoke-virtual {p1, v0, v2}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    return v1

    :cond_0
    return v3

    :cond_1
    const-string v0, "backtrace"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "([a-z]+_){1,2}[a-z]+.so"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_2
    const-string v4, ""

    :goto_0
    sget-object v5, Lcom/qiniu/pili/droid/crash/b;->b:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    return v3

    :cond_4
    :goto_1
    sget-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->native_backtrace:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    move-result-object v0

    sget-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->so_name:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {v0, v2, v4}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    move-result-object v0

    sget-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->crash_type:Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v3, "Crash type"

    invoke-virtual {p1, v3}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    return v1
.end method

.method b(Lcom/qiniu/pili/droid/crash/i;)V
    .locals 3

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/crash/d;->c(Lcom/qiniu/pili/droid/crash/i;)V

    const-string v0, "java stacktrace"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->java_stacktrace:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->exception_name:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-static {v0}, Lcom/qiniu/pili/droid/crash/k;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->exception_location:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-static {v0}, Lcom/qiniu/pili/droid/crash/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->crash_type:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "native"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "build id"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->build_id:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-static {v0}, Lcom/qiniu/pili/droid/crash/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    :cond_1
    const-string/jumbo v0, "stack"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->native_stack:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    :cond_2
    const-string/jumbo v0, "signal"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->signal:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    :cond_3
    const-string v0, "code"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->code:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    :cond_4
    const-string v0, "fault addr"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->fault_addr:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    :cond_5
    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->crash_type:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "anr"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    :try_start_1
    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->dropbox:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v1, Lcom/qiniu/pili/droid/crash/e;

    invoke-direct {v1}, Lcom/qiniu/pili/droid/crash/e;-><init>()V

    iget-object v2, p0, Lcom/qiniu/pili/droid/crash/d;->a:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/qiniu/pili/droid/crash/e;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    nop

    :cond_6
    :goto_1
    const-string/jumbo v0, "tname"

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    :try_start_2
    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->thread_name:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/crash/i;->c()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :cond_7
    sget-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->thread_name:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    :catch_2
    :goto_2
    :try_start_3
    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->logcat:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-static {}, Lcom/qiniu/pili/droid/crash/k;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
