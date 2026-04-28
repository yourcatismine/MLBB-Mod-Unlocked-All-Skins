.class public final Lcom/bytedance/tracing/core/c$a;
.super Ljava/lang/Object;
.source "TraceWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/tracing/core/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field a:Lcom/bytedance/tracing/core/a;

.field b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/tracing/core/a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/tracing/core/c$a;->a:Lcom/bytedance/tracing/core/a;

    iput-object p2, p0, Lcom/bytedance/tracing/core/c$a;->b:Ljava/lang/String;

    return-void
.end method
