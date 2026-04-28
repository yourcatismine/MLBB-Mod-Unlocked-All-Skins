.class public interface abstract Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;
.super Ljava/lang/Object;
.source "LogTrace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/LogTrace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LogRequestTraceCallback"
.end annotation


# static fields
.field public static final CATE_OR_TAG_IS_EMPTY:I = 0x0

.field public static final DROP_EVENT_DUE_TO_HIT_BLOCK_LIST:I = 0x2

.field public static final DROP_EVENT_DUE_TO_NOT_INIT_OK:I = 0x3

.field public static final DROP_EVENT_DUE_TO_NO_INSTANCE_AND_CACHE_FULL:I = 0x1

.field public static final DROP_EVENT_DUE_TO_NO_SESSION:I = 0x4


# virtual methods
.method public abstract onEventDiscard(I)V
.end method

.method public abstract onEventExpired(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onEventInsertResult(ZJ)V
.end method

.method public abstract onEventSizeOverflow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract onLogDataStateChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end method

.method public abstract onLogRequestResult(ZLjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onPackSizeOverflow(Ljava/lang/String;)V
.end method
