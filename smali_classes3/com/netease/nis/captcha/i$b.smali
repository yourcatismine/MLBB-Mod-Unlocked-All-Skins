.class public Lcom/netease/nis/captcha/i$b;
.super Ljava/lang/Object;
.source "StatisticsUploader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/netease/nis/captcha/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/netease/nis/captcha/i$b$a;
    }
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;

.field h:Ljava/lang/String;

.field i:Ljava/lang/String;

.field j:Lcom/netease/nis/captcha/i$b$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "captcha"

    iput-object v0, p0, Lcom/netease/nis/captcha/i$b;->a:Ljava/lang/String;

    const-string v0, "Android"

    iput-object v0, p0, Lcom/netease/nis/captcha/i$b;->d:Ljava/lang/String;

    const-string/jumbo v0, "v1"

    iput-object v0, p0, Lcom/netease/nis/captcha/i$b;->i:Ljava/lang/String;

    new-instance v0, Lcom/netease/nis/captcha/i$b$a;

    invoke-direct {v0}, Lcom/netease/nis/captcha/i$b$a;-><init>()V

    iput-object v0, p0, Lcom/netease/nis/captcha/i$b;->j:Lcom/netease/nis/captcha/i$b$a;

    return-void
.end method
