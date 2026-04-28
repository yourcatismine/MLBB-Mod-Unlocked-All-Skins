.class Lcom/bytedance/apm/block/d;
.super Ljava/lang/Object;
.source "BlockRecord.java"


# instance fields
.field a:Z

.field b:Ljava/lang/String;

.field c:Z

.field d:Z

.field e:Z

.field f:Z

.field g:J

.field h:J

.field i:J

.field j:Z

.field k:Z

.field volatile l:Z

.field m:Z

.field n:J

.field o:J

.field p:[Ljava/lang/StackTraceElement;

.field q:[Ljava/lang/StackTraceElement;

.field r:Ljava/lang/String;

.field s:Ljava/lang/String;

.field t:Ljava/lang/String;

.field u:Lorg/json/JSONObject;

.field v:Lorg/json/JSONObject;

.field w:Lorg/json/JSONObject;

.field x:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->c:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->d:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->e:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->f:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/bytedance/apm/block/d;->g:J

    iput-wide v1, p0, Lcom/bytedance/apm/block/d;->h:J

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->j:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->k:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->l:Z

    iput-wide p1, p0, Lcom/bytedance/apm/block/d;->g:J

    iput-object p3, p0, Lcom/bytedance/apm/block/d;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a()Lcom/bytedance/apm/block/d;
    .locals 4

    new-instance v0, Lcom/bytedance/apm/block/d;

    iget-wide v1, p0, Lcom/bytedance/apm/block/d;->g:J

    iget-object v3, p0, Lcom/bytedance/apm/block/d;->b:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/apm/block/d;-><init>(JLjava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/block/d;->h:J

    iput-wide v1, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->a:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->a:Z

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->c:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->c:Z

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->d:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->d:Z

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->e:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->e:Z

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->f:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->f:Z

    iget-wide v1, p0, Lcom/bytedance/apm/block/d;->i:J

    iput-wide v1, v0, Lcom/bytedance/apm/block/d;->i:J

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->j:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->j:Z

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->k:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->k:Z

    iget-wide v1, p0, Lcom/bytedance/apm/block/d;->n:J

    iput-wide v1, v0, Lcom/bytedance/apm/block/d;->n:J

    iget-wide v1, p0, Lcom/bytedance/apm/block/d;->o:J

    iput-wide v1, v0, Lcom/bytedance/apm/block/d;->o:J

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->s:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->s:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->u:Lorg/json/JSONObject;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->u:Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->v:Lorg/json/JSONObject;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->v:Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->w:Lorg/json/JSONObject;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->w:Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm/block/d;->x:Lorg/json/JSONObject;

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->x:Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/apm/block/d;->m:Z

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->m:Z

    return-object v0
.end method

.method a(JLjava/lang/String;)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/block/d;->g:J

    iput-object p3, p0, Lcom/bytedance/apm/block/d;->b:Ljava/lang/String;

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/bytedance/apm/block/d;->h:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/d;->a:Z

    return-void
.end method

.method b()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->c:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->d:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->e:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->f:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/bytedance/apm/block/d;->i:J

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->j:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->l:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->k:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/d;->m:Z

    iput-wide v1, p0, Lcom/bytedance/apm/block/d;->n:J

    iput-wide v1, p0, Lcom/bytedance/apm/block/d;->o:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->s:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->t:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->u:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->v:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->w:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/bytedance/apm/block/d;->x:Lorg/json/JSONObject;

    return-void
.end method
