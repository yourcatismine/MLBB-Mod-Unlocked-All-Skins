.class final Lcom/bytedance/gameprotect/k$b;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ltt/g/p/f/n/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/gameprotect/k;->a(JLjava/lang/String;[BLjava/util/Map;Ljava/util/Map;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/gameprotect/k$b;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Exception;)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/gameprotect/k$b;->a:J

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/bytedance/gameprotect/o;->a(JLjava/lang/String;)V

    return-void
.end method

.method public a(Ltt/g/p/f/n/h;)V
    .locals 3

    iget-wide v0, p0, Lcom/bytedance/gameprotect/k$b;->a:J

    invoke-virtual {p1}, Ltt/g/p/f/n/h;->a()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ltt/g/p/f/n/h;->b()[B

    move-result-object p1

    invoke-static {v0, v1, v2, p1}, Lcom/bytedance/gameprotect/o;->a(JLjava/lang/String;[B)V

    return-void
.end method
