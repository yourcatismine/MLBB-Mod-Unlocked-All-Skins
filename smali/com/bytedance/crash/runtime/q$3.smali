.class Lcom/bytedance/crash/runtime/q$3;
.super Ljava/lang/Object;
.source "RuntimeContext.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;Ljava/lang/String;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/bytedance/crash/runtime/q$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/runtime/q;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/q;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/q$3;->a:Lcom/bytedance/crash/runtime/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/bytedance/crash/runtime/q$a;Lcom/bytedance/crash/runtime/q$a;)I
    .locals 2

    invoke-static {p1}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v0

    invoke-static {p2}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide p1

    sub-long/2addr v0, p1

    long-to-int p1, v0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedance/crash/runtime/q$a;

    check-cast p2, Lcom/bytedance/crash/runtime/q$a;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/crash/runtime/q$3;->compare(Lcom/bytedance/crash/runtime/q$a;Lcom/bytedance/crash/runtime/q$a;)I

    move-result p1

    return p1
.end method
