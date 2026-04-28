.class final Lcom/bytedance/apm6/foundation/safety/b$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "CustomExceptionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/foundation/safety/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/foundation/safety/b$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm6/foundation/safety/b$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm6/foundation/safety/b$1;->c:Ljava/lang/Throwable;

    invoke-direct {p0}, Lcom/bytedance/apm6/util/timetask/a;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/foundation/safety/b$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm6/foundation/safety/b$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/apm6/foundation/safety/b$1;->c:Ljava/lang/Throwable;

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm6/foundation/safety/b;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
