.class public Lcom/bytedance/crash/runtime/config/b;
.super Ljava/lang/Object;
.source "ConfigPropGetter.java"


# static fields
.field private static final b:Lcom/bytedance/crash/runtime/config/b;


# instance fields
.field private a:Lcom/bytedance/crash/runtime/config/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/runtime/config/b$1;

    invoke-direct {v0}, Lcom/bytedance/crash/runtime/config/b$1;-><init>()V

    sput-object v0, Lcom/bytedance/crash/runtime/config/b;->b:Lcom/bytedance/crash/runtime/config/b;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/config/b;->b:Lcom/bytedance/crash/runtime/config/b;

    invoke-direct {p0, v0}, Lcom/bytedance/crash/runtime/config/b;-><init>(Lcom/bytedance/crash/runtime/config/b;)V

    return-void
.end method

.method constructor <init>(Lcom/bytedance/crash/runtime/config/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/runtime/config/b;->a:Lcom/bytedance/crash/runtime/config/b;

    return-void
.end method


# virtual methods
.method public getCustomValue(Lcom/bytedance/crash/CrashType;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/b;->a:Lcom/bytedance/crash/runtime/config/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/crash/runtime/config/b;->getCustomValue(Lcom/bytedance/crash/CrashType;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getHeaderValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/b;->a:Lcom/bytedance/crash/runtime/config/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/runtime/config/b;->getHeaderValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getJavaInfo(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/b;->a:Lcom/bytedance/crash/runtime/config/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/runtime/config/b;->getJavaInfo(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLimitInfo(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/b;->a:Lcom/bytedance/crash/runtime/config/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/runtime/config/b;->getLimitInfo(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTagValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/config/b;->a:Lcom/bytedance/crash/runtime/config/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/runtime/config/b;->getTagValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
