.class Lcom/bytedance/apm/report/b$1;
.super Ljava/lang/Object;
.source "FileUploadServiceImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/report/b;->uploadFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/util/List;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lorg/json/JSONObject;

.field final synthetic g:Lcom/bytedance/services/apm/api/f;

.field final synthetic h:Lcom/bytedance/apm/report/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/report/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/report/b$1;->h:Lcom/bytedance/apm/report/b;

    iput-object p2, p0, Lcom/bytedance/apm/report/b$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/report/b$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/apm/report/b$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/apm/report/b$1;->d:Ljava/util/List;

    iput-object p6, p0, Lcom/bytedance/apm/report/b$1;->e:Ljava/lang/String;

    iput-object p7, p0, Lcom/bytedance/apm/report/b$1;->f:Lorg/json/JSONObject;

    iput-object p8, p0, Lcom/bytedance/apm/report/b$1;->g:Lcom/bytedance/services/apm/api/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm/report/b$1;->h:Lcom/bytedance/apm/report/b;

    iget-object v1, p0, Lcom/bytedance/apm/report/b$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/apm/report/b$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/apm/report/b$1;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedance/apm/report/b$1;->d:Ljava/util/List;

    iget-object v5, p0, Lcom/bytedance/apm/report/b$1;->e:Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/apm/report/b$1;->f:Lorg/json/JSONObject;

    iget-object v7, p0, Lcom/bytedance/apm/report/b$1;->g:Lcom/bytedance/services/apm/api/f;

    invoke-static/range {v0 .. v7}, Lcom/bytedance/apm/report/b;->a(Lcom/bytedance/apm/report/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V

    return-void
.end method
