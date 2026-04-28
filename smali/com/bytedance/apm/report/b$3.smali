.class final Lcom/bytedance/apm/report/b$3;
.super Ljava/lang/Object;
.source "FileUploadServiceImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/report/b;->uploadMappingFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lorg/json/JSONObject;

.field final synthetic g:Ljava/lang/String;

.field final synthetic h:Lcom/bytedance/services/apm/api/f;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/report/b$3;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/report/b$3;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/report/b$3;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/apm/report/b$3;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/apm/report/b$3;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/bytedance/apm/report/b$3;->f:Lorg/json/JSONObject;

    iput-object p7, p0, Lcom/bytedance/apm/report/b$3;->g:Ljava/lang/String;

    iput-object p8, p0, Lcom/bytedance/apm/report/b$3;->h:Lcom/bytedance/services/apm/api/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm/report/b$3;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/report/b$3;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/apm/report/b$3;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/apm/report/b$3;->d:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedance/apm/report/b$3;->e:Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/apm/report/b$3;->f:Lorg/json/JSONObject;

    iget-object v6, p0, Lcom/bytedance/apm/report/b$3;->g:Ljava/lang/String;

    iget-object v7, p0, Lcom/bytedance/apm/report/b$3;->h:Lcom/bytedance/services/apm/api/f;

    invoke-static/range {v0 .. v7}, Lcom/bytedance/apm/report/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V

    return-void
.end method
