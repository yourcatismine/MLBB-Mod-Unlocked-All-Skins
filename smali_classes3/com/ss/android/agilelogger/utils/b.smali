.class public Lcom/ss/android/agilelogger/utils/b;
.super Ljava/lang/Object;
.source "FormatUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/agilelogger/utils/b$a;
    }
.end annotation


# static fields
.field private static a:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/ss/android/agilelogger/utils/b$a;",
            "Lcom/ss/android/agilelogger/formatter/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->MSG:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/message/a;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/message/a;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->JSON:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/message/json/a;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/message/json/a;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/message/object/a;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/message/object/a;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->INTENT:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/message/object/b;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/message/object/b;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/border/b;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/border/b;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/stacktrace/a;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/stacktrace/a;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->THREAD:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/thread/a;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/thread/a;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

    new-instance v2, Lcom/ss/android/agilelogger/formatter/message/throwable/a;

    invoke-direct {v2}, Lcom/ss/android/agilelogger/formatter/message/throwable/a;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/content/Intent;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/android/agilelogger/formatter/b;

    check-cast p0, Lcom/ss/android/agilelogger/formatter/message/object/b;

    invoke-virtual {p0, p1}, Lcom/ss/android/agilelogger/formatter/message/object/b;->format(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/os/Bundle;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/android/agilelogger/formatter/b;

    check-cast p0, Lcom/ss/android/agilelogger/formatter/message/object/a;

    invoke-virtual {p0, p1}, Lcom/ss/android/agilelogger/formatter/message/object/a;->format(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/agilelogger/formatter/b;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, p0, v1

    invoke-interface {v0, p0}, Lcom/ss/android/agilelogger/formatter/b;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-interface {v0, p1}, Lcom/ss/android/agilelogger/formatter/b;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1
.end method

.method public static format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Thread;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/android/agilelogger/formatter/b;

    invoke-interface {p0, p1}, Lcom/ss/android/agilelogger/formatter/b;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/android/agilelogger/formatter/b;

    invoke-interface {p0, p1}, Lcom/ss/android/agilelogger/formatter/b;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static format(Lcom/ss/android/agilelogger/utils/b$a;[Ljava/lang/StackTraceElement;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/utils/b;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ss/android/agilelogger/formatter/b;

    invoke-interface {p0, p1}, Lcom/ss/android/agilelogger/formatter/b;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
